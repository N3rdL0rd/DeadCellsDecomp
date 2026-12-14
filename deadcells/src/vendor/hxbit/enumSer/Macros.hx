package hxbit.enumSer;

import achievements.EAchievement as Pkg_achievements_EAchievement;
import level.GameplayMod as Pkg_level_GameplayMod;
import level.LoreEvent as Pkg_level_LoreEvent;
import level.MerchantType as Pkg_level_MerchantType;
import level.RoomLinkType as Pkg_level_RoomLinkType;
import level.RoomLoot as Pkg_level_RoomLoot;
import level.ZDoorContentClue as Pkg_level_ZDoorContentClue;
import level.ZDoorType as Pkg_level_ZDoorType;

class Hxbit_PropTypeDesc {
    public static function doUnserialize(ctx: hxbit.Serializer): hxbit.PropTypeDesc {
        var _name: String;
        var __e: hxbit.PropTypeDesc;
        var _fields: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>;
        var var95: Int;
        var ctxInput5: haxe.io.Bytes;
        var ctxInPos2: Int;
        var var22: Int;
        var var98: Int;
        var e0: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var var106: Int;
        var var107: hxbit.PropTypeDesc;
        var var108: String;
        var ctxInput6: haxe.io.Bytes;
        var ctxInPos6: Int;
        var var114: Int;
        var var116: Int;
        var var14: String;
        var ctxInput7: haxe.io.Bytes;
        var ctxInPos7: Int;
        var var132: Int;
        var get2: Int;
        var _t: hxbit.PropTypeDesc;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return hxbit.PropTypeDesc.PInt;
            case 2:
                return hxbit.PropTypeDesc.PFloat;
            case 3:
                return hxbit.PropTypeDesc.PBool;
            case 4:
                return hxbit.PropTypeDesc.PString;
            case 5:
                return hxbit.PropTypeDesc.PBytes;
            case 6:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var39: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                var var41: Int = ctxInput2.get(ctxInPos3);
                if (var41 == 128) {
                    var41 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var41 == 0) {
                    _name = null;
                } else {
                    _name = ctx.input.getString(ctx.inPos, var41 - 1, null);
                    ctx.inPos += var41 - 1;
                }
                return hxbit.PropTypeDesc.PSerializable(_name);
            case 7:
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                var var57: Int = ctxInPos4;
                ctx.inPos = ctxInPos4 + 1;
                var var59: Int = ctxInput3.get(ctxInPos4);
                if (var59 == 128) {
                    var59 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var59 == 0) {
                    _name = null;
                } else {
                    _name = ctx.input.getString(ctx.inPos, var59 - 1, null);
                    ctx.inPos += var59 - 1;
                }
                return hxbit.PropTypeDesc.PEnum(_name);
            case 8:
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                var _k: hxbit.PropTypeDesc = __e;
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                var _v: hxbit.PropTypeDesc = __e;
                return hxbit.PropTypeDesc.PMap((_k : Dynamic), (__e : Dynamic));
            case 9:
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                return hxbit.PropTypeDesc.PArray((__e : Dynamic));
            case 10:
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var80: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                var var82: Int = ctxInput4.get(ctxInPos5);
                if (var82 == 128) {
                    var82 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var82 == 0) {
                    _fields = null;
                } else {
                    _fields = ([] : Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>);
                    var95 = var82 - 1;
                    for (var20 in 0...var95) {
                        ctxInput5 = ctx.input;
                        ctxInPos2 = ctx.inPos;
                        var22 = ctxInPos2;
                        ctx.inPos = ctxInPos2 + 1;
                        var98 = ctxInput5.get(ctxInPos2);
                        if (var98 == 128) {
                            var98 = ctx.input.getInt32(ctx.inPos);
                            ctx.inPos += 4;
                        }
                        if (var98 == 0) {
                            e0 = null;
                        } else {
                            var106 = var98 - 1;
                            var107 = null;
                            var108 = null;
                            if (var106 & 1 != 0) {
                                ctxInput6 = ctx.input;
                                ctxInPos6 = ctx.inPos;
                                var114 = ctxInPos6;
                                ctx.inPos = ctxInPos6 + 1;
                                var116 = ctxInput6.get(ctxInPos6);
                                if (var116 == 128) {
                                    var116 = ctx.input.getInt32(ctx.inPos);
                                    ctx.inPos += 4;
                                }
                                if (var116 == 0) {
                                    var14 = null;
                                } else {
                                    var14 = ctx.input.getString(ctx.inPos, var116 - 1, null);
                                    ctx.inPos += var116 - 1;
                                }
                                var108 = var14;
                            }
                            ctxInput7 = ctx.input;
                            ctxInPos7 = ctx.inPos;
                            var132 = ctxInPos7;
                            ctx.inPos = ctxInPos7 + 1;
                            get2 = ctxInput7.get(ctxInPos7);
                            if (var106 & 2 != 0) {
                                var107 = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                            }
                            e0 = { name: var108, opt: get2 != 0, type: var107 };
                        }
                        _fields[var20] = e0;
                    }
                }
                return hxbit.PropTypeDesc.PObj(_fields);
            case 11:
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                return hxbit.PropTypeDesc.PAlias((__e : Dynamic));
            case 12:
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                return hxbit.PropTypeDesc.PVector((__e : Dynamic));
            case 13:
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                _t = __e;
                return hxbit.PropTypeDesc.PNull((__e : Dynamic));
            case 14:
                return hxbit.PropTypeDesc.PUnknown;
            case 15:
                return hxbit.PropTypeDesc.PDynamic;
            case 16:
                return hxbit.PropTypeDesc.PInt64;
            case 17:
                __e = hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doUnserialize(ctx);
                _t = __e;
                return hxbit.PropTypeDesc.PFlags((__e : Dynamic));
            case 18:
                return hxbit.PropTypeDesc.PStruct;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: hxbit.PropTypeDesc): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var name: String;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ofString2: haxe.io.Bytes;
        var var91: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var ctxOut12: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ofString3: haxe.io.Bytes;
        var var147: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var k: hxbit.PropTypeDesc;
        var ctxOut17: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var var222: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var var253: Int;
        var var16: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var ctxOut24: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var var266: Int;
        var var272: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var name2: String;
        var ctxOut28: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ofString4: haxe.io.Bytes;
        var var318: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut30: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var var353: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var t: hxbit.PropTypeDesc;
        var ctxOut35: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ctxOut36: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ctxOut38: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut39: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ctxOut40: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case PInt:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case PFloat:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case PBool:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case PString:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case PBytes:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case PSerializable(enumParam445):
                    name = enumParam445;
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                    if (name == null) {
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        b9 = (@:privateAccess ctxOut8.b);
                        pos9 = (@:privateAccess ctxOut8.pos);
                        @:privateAccess ctxOut8.pos = pos9 + 1;
                        b9[pos9] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(name, null);
                        var91 = ofString2.length + 1;
                        if (var91 >= 0 && var91 < 128) {
                            ctxOut9 = ctx.out;
                            if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                                (@:privateAccess ctxOut9.__expand(0));
                            }
                            b10 = (@:privateAccess ctxOut9.b);
                            pos10 = (@:privateAccess ctxOut9.pos);
                            @:privateAccess ctxOut9.pos = pos10 + 1;
                            b10[pos10] = var91;
                        } else {
                            ctxOut10 = ctx.out;
                            if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                                (@:privateAccess ctxOut10.__expand(0));
                            }
                            b11 = (@:privateAccess ctxOut10.b);
                            pos11 = (@:privateAccess ctxOut10.pos);
                            @:privateAccess ctxOut10.pos = pos11 + 1;
                            b11[pos11] = 128;
                            ctxOut11 = ctx.out;
                            if ((@:privateAccess ctxOut11.size) < (@:privateAccess ctxOut11.pos) + 4) {
                                (@:privateAccess ctxOut11.__expand(0));
                            }
                            (@:privateAccess ctxOut11.b).setI32((@:privateAccess ctxOut11.pos), var91);
                            @:privateAccess ctxOut11.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                case PEnum(enumParam446):
                    name = enumParam446;
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut12.b);
                    pos12 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos12 + 1;
                    b12[pos12] = 7;
                    if (name == null) {
                        ctxOut13 = ctx.out;
                        if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                            (@:privateAccess ctxOut13.__expand(0));
                        }
                        b13 = (@:privateAccess ctxOut13.b);
                        pos13 = (@:privateAccess ctxOut13.pos);
                        @:privateAccess ctxOut13.pos = pos13 + 1;
                        b13[pos13] = 0;
                    } else {
                        ofString3 = haxe.io.Bytes.ofString(name, null);
                        var147 = ofString3.length + 1;
                        if (var147 >= 0 && var147 < 128) {
                            ctxOut14 = ctx.out;
                            if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                                (@:privateAccess ctxOut14.__expand(0));
                            }
                            b14 = (@:privateAccess ctxOut14.b);
                            pos14 = (@:privateAccess ctxOut14.pos);
                            @:privateAccess ctxOut14.pos = pos14 + 1;
                            b14[pos14] = var147;
                        } else {
                            ctxOut15 = ctx.out;
                            if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                                (@:privateAccess ctxOut15.__expand(0));
                            }
                            b15 = (@:privateAccess ctxOut15.b);
                            pos15 = (@:privateAccess ctxOut15.pos);
                            @:privateAccess ctxOut15.pos = pos15 + 1;
                            b15[pos15] = 128;
                            ctxOut16 = ctx.out;
                            if ((@:privateAccess ctxOut16.size) < (@:privateAccess ctxOut16.pos) + 4) {
                                (@:privateAccess ctxOut16.__expand(0));
                            }
                            (@:privateAccess ctxOut16.b).setI32((@:privateAccess ctxOut16.pos), var147);
                            @:privateAccess ctxOut16.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                    }
                case PMap(enumParam447, var13):
                    v = var13;
                    k = enumParam447;
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut17.b);
                    pos16 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos16 + 1;
                    b16[pos16] = 8;
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, k);
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, v);
                case PArray(enumParam448):
                    k = enumParam448;
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b17 = (@:privateAccess ctxOut18.b);
                    pos17 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos17 + 1;
                    b17[pos17] = 9;
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, k);
                case PObj(fields):
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b18 = (@:privateAccess ctxOut19.b);
                    pos18 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos18 + 1;
                    b18[pos18] = 10;
                    if (fields == null) {
                        ctxOut20 = ctx.out;
                        if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                            (@:privateAccess ctxOut20.__expand(0));
                        }
                        b19 = (@:privateAccess ctxOut20.b);
                        pos19 = (@:privateAccess ctxOut20.pos);
                        @:privateAccess ctxOut20.pos = pos19 + 1;
                        b19[pos19] = 0;
                    } else {
                        var222 = fields.length + 1;
                        if (var222 >= 0 && var222 < 128) {
                            ctxOut21 = ctx.out;
                            if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                                (@:privateAccess ctxOut21.__expand(0));
                            }
                            b20 = (@:privateAccess ctxOut21.b);
                            pos20 = (@:privateAccess ctxOut21.pos);
                            @:privateAccess ctxOut21.pos = pos20 + 1;
                            b20[pos20] = var222;
                        } else {
                            ctxOut22 = ctx.out;
                            if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                                (@:privateAccess ctxOut22.__expand(0));
                            }
                            b21 = (@:privateAccess ctxOut22.b);
                            pos21 = (@:privateAccess ctxOut22.pos);
                            @:privateAccess ctxOut22.pos = pos21 + 1;
                            b21[pos21] = 128;
                            ctxOut23 = ctx.out;
                            if ((@:privateAccess ctxOut23.size) < (@:privateAccess ctxOut23.pos) + 4) {
                                (@:privateAccess ctxOut23.__expand(0));
                            }
                            (@:privateAccess ctxOut23.b).setI32((@:privateAccess ctxOut23.pos), var222);
                            @:privateAccess ctxOut23.pos += 4;
                        }
                        var253 = 0;
                        while (true) {
                            if (var253 >= fields.length) {
                                break;
                            }
                            var16 = fields[var253];
                            var253++;
                            if (var16 == null) {
                                ctxOut24 = ctx.out;
                                if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                                    (@:privateAccess ctxOut24.__expand(0));
                                }
                                b22 = (@:privateAccess ctxOut24.b);
                                pos22 = (@:privateAccess ctxOut24.pos);
                                @:privateAccess ctxOut24.pos = pos22 + 1;
                                b22[pos22] = 0;
                            } else {
                                var266 = 0;
                                if (var16.name != null) {
                                    var266 = var266 | 1;
                                }
                                if (var16.type != null) {
                                    var266 = var266 | 2;
                                }
                                var272 = var266 + 1;
                                if (var266 + 1 >= 0 && var266 + 1 < 128) {
                                    ctxOut25 = ctx.out;
                                    if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                                        (@:privateAccess ctxOut25.__expand(0));
                                    }
                                    b23 = (@:privateAccess ctxOut25.b);
                                    pos23 = (@:privateAccess ctxOut25.pos);
                                    @:privateAccess ctxOut25.pos = pos23 + 1;
                                    b23[pos23] = var272;
                                } else {
                                    ctxOut26 = ctx.out;
                                    if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                                        (@:privateAccess ctxOut26.__expand(0));
                                    }
                                    b24 = (@:privateAccess ctxOut26.b);
                                    pos24 = (@:privateAccess ctxOut26.pos);
                                    @:privateAccess ctxOut26.pos = pos24 + 1;
                                    b24[pos24] = 128;
                                    ctxOut27 = ctx.out;
                                    if ((@:privateAccess ctxOut27.size) < (@:privateAccess ctxOut27.pos) + 4) {
                                        (@:privateAccess ctxOut27.__expand(0));
                                    }
                                    (@:privateAccess ctxOut27.b).setI32((@:privateAccess ctxOut27.pos), var272);
                                    @:privateAccess ctxOut27.pos += 4;
                                }
                                if (var266 & 1 != 0) {
                                    name2 = var16.name;
                                    if (name2 == null) {
                                        ctxOut28 = ctx.out;
                                        if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                                            (@:privateAccess ctxOut28.__expand(0));
                                        }
                                        b25 = (@:privateAccess ctxOut28.b);
                                        pos25 = (@:privateAccess ctxOut28.pos);
                                        @:privateAccess ctxOut28.pos = pos25 + 1;
                                        b25[pos25] = 0;
                                    } else {
                                        ofString4 = haxe.io.Bytes.ofString(name2, null);
                                        var318 = ofString4.length + 1;
                                        if (var318 >= 0 && var318 < 128) {
                                            ctxOut29 = ctx.out;
                                            if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                                                (@:privateAccess ctxOut29.__expand(0));
                                            }
                                            b26 = (@:privateAccess ctxOut29.b);
                                            pos26 = (@:privateAccess ctxOut29.pos);
                                            @:privateAccess ctxOut29.pos = pos26 + 1;
                                            b26[pos26] = var318;
                                        } else {
                                            ctxOut30 = ctx.out;
                                            if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                                                (@:privateAccess ctxOut30.__expand(0));
                                            }
                                            b27 = (@:privateAccess ctxOut30.b);
                                            pos27 = (@:privateAccess ctxOut30.pos);
                                            @:privateAccess ctxOut30.pos = pos27 + 1;
                                            b27[pos27] = 128;
                                            ctxOut31 = ctx.out;
                                            if ((@:privateAccess ctxOut31.size) < (@:privateAccess ctxOut31.pos) + 4) {
                                                (@:privateAccess ctxOut31.__expand(0));
                                            }
                                            (@:privateAccess ctxOut31.b).setI32((@:privateAccess ctxOut31.pos), var318);
                                            @:privateAccess ctxOut31.pos += 4;
                                        }
                                        (@:privateAccess ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                                    }
                                }
                                var353 = (var16.opt ? 1 : 0);
                                ctxOut32 = ctx.out;
                                if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                                    (@:privateAccess ctxOut32.__expand(0));
                                }
                                b28 = (@:privateAccess ctxOut32.b);
                                pos28 = (@:privateAccess ctxOut32.pos);
                                @:privateAccess ctxOut32.pos = pos28 + 1;
                                b28[pos28] = var353;
                                if (var266 & 2 != 0) {
                                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, var16.type);
                                }
                            }
                        }
                    }
                case PAlias(enumParam449):
                    k = enumParam449;
                    ctxOut33 = ctx.out;
                    if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                        (@:privateAccess ctxOut33.__expand(0));
                    }
                    b29 = (@:privateAccess ctxOut33.b);
                    pos29 = (@:privateAccess ctxOut33.pos);
                    @:privateAccess ctxOut33.pos = pos29 + 1;
                    b29[pos29] = 11;
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, k);
                case PVector(enumParam450):
                    k = enumParam450;
                    ctxOut34 = ctx.out;
                    if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                        (@:privateAccess ctxOut34.__expand(0));
                    }
                    b30 = (@:privateAccess ctxOut34.b);
                    pos30 = (@:privateAccess ctxOut34.pos);
                    @:privateAccess ctxOut34.pos = pos30 + 1;
                    b30[pos30] = 12;
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, k);
                case PNull(enumParam451):
                    t = enumParam451;
                    ctxOut35 = ctx.out;
                    if ((@:privateAccess ctxOut35.pos) == (@:privateAccess ctxOut35.size)) {
                        (@:privateAccess ctxOut35.__expand(0));
                    }
                    b31 = (@:privateAccess ctxOut35.b);
                    pos31 = (@:privateAccess ctxOut35.pos);
                    @:privateAccess ctxOut35.pos = pos31 + 1;
                    b31[pos31] = 13;
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, t);
                case PUnknown:
                    ctxOut36 = ctx.out;
                    if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                        (@:privateAccess ctxOut36.__expand(0));
                    }
                    b32 = (@:privateAccess ctxOut36.b);
                    pos32 = (@:privateAccess ctxOut36.pos);
                    @:privateAccess ctxOut36.pos = pos32 + 1;
                    b32[pos32] = 14;
                case PDynamic:
                    ctxOut37 = ctx.out;
                    if ((@:privateAccess ctxOut37.pos) == (@:privateAccess ctxOut37.size)) {
                        (@:privateAccess ctxOut37.__expand(0));
                    }
                    b33 = (@:privateAccess ctxOut37.b);
                    pos33 = (@:privateAccess ctxOut37.pos);
                    @:privateAccess ctxOut37.pos = pos33 + 1;
                    b33[pos33] = 15;
                case PInt64:
                    ctxOut38 = ctx.out;
                    if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                        (@:privateAccess ctxOut38.__expand(0));
                    }
                    b34 = (@:privateAccess ctxOut38.b);
                    pos34 = (@:privateAccess ctxOut38.pos);
                    @:privateAccess ctxOut38.pos = pos34 + 1;
                    b34[pos34] = 16;
                case PFlags(enumParam452):
                    t = enumParam452;
                    ctxOut39 = ctx.out;
                    if ((@:privateAccess ctxOut39.pos) == (@:privateAccess ctxOut39.size)) {
                        (@:privateAccess ctxOut39.__expand(0));
                    }
                    b35 = (@:privateAccess ctxOut39.b);
                    pos35 = (@:privateAccess ctxOut39.pos);
                    @:privateAccess ctxOut39.pos = pos35 + 1;
                    b35[pos35] = 17;
                    hxbit.enumSer.Macros.Hxbit_PropTypeDesc.doSerialize(ctx, t);
                case PStruct:
                    ctxOut40 = ctx.out;
                    if ((@:privateAccess ctxOut40.pos) == (@:privateAccess ctxOut40.size)) {
                        (@:privateAccess ctxOut40.__expand(0));
                    }
                    b36 = (@:privateAccess ctxOut40.b);
                    pos36 = (@:privateAccess ctxOut40.pos);
                    @:privateAccess ctxOut40.pos = pos36 + 1;
                    b36[pos36] = 18;
            }
        }
    }
}

class Achievement_ID {
    public static function doUnserialize(ctx: hxbit.Serializer): std.Achievement_ID {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return std.Achievement_ID.BIOME_REACHED_COURTYARD;
            case 2:
                return std.Achievement_ID.BIOME_REACHED_PRISONROOF;
            case 3:
                return std.Achievement_ID.BIOME_REACHED_BRIDGE;
            case 4:
                return std.Achievement_ID.BIOME_REACHED_OSSUARY;
            case 5:
                return std.Achievement_ID.BIOME_REACHED_PRISONDEPTH;
            case 6:
                return std.Achievement_ID.BIOME_REACHED_SEWERS;
            case 7:
                return std.Achievement_ID.BIOME_REACHED_SEWERSDEPTH;
            case 8:
                return std.Achievement_ID.BIOME_REACHED_STILTVILLAGE;
            case 9:
                return std.Achievement_ID.BIOME_REACHED_CEMETERY;
            case 10:
                return std.Achievement_ID.BIOME_REACHED_CRYPT;
            case 11:
                return std.Achievement_ID.BIOME_REACHED_CLOCKTOWER;
            case 12:
                return std.Achievement_ID.BIOME_REACHED_TOPCLOCKTOWER;
            case 13:
                return std.Achievement_ID.BIOME_REACHED_ANCIENTTEMPLE;
            case 14:
                return std.Achievement_ID.BIOME_REACHED_CASTLE;
            case 15:
                return std.Achievement_ID.BIOME_REACHED_THRONE;
            case 16:
                return std.Achievement_ID.EXPLO_GETRUNE_VINE;
            case 17:
                return std.Achievement_ID.EXPLO_GETRUNE_SCORING;
            case 18:
                return std.Achievement_ID.EXPLO_GETRUNE_TELEPORT;
            case 19:
                return std.Achievement_ID.EXPLO_GETRUNE_BREAKGROUND;
            case 20:
                return std.Achievement_ID.EXPLO_GETRUNE_WALLGRAB;
            case 21:
                return std.Achievement_ID.EXPLO_FIRST_TIMEDDOOR;
            case 22:
                return std.Achievement_ID.EXPLO_FIRST_RIFTCHALLENGE;
            case 23:
                return std.Achievement_ID.EXPLO_FIRST_SECRETZONE;
            case 24:
                return std.Achievement_ID.FEAT_KILLWITH_ELEVATOR;
            case 25:
                return std.Achievement_ID.FEAT_KILLYOURSELF_ELEVATOR;
            case 26:
                return std.Achievement_ID.FEAT_KILLYOURSELF_NOPE;
            case 27:
                return std.Achievement_ID.FEAT_DEATH_LOST_100_CELLS;
            case 28:
                return std.Achievement_ID.FEAT_DIVE_SPIKES;
            case 29:
                return std.Achievement_ID.FEAT_ENDGAME_STARTWEAPON;
            case 30:
                return std.Achievement_ID.FEAT_SURVIVE_CURSE;
            case 31:
                return std.Achievement_ID.FEAT_COMPLETE_1_DAILYRUN;
            case 32:
                return std.Achievement_ID.FIGHT_BEAT_100_ELITES;
            case 33:
                return std.Achievement_ID.FIGHT_BEAT_BEHEMOTH;
            case 34:
                return std.Achievement_ID.FIGHT_BEAT_BEHOLDER;
            case 35:
                return std.Achievement_ID.FIGHT_BEAT_BERSERK;
            case 36:
                return std.Achievement_ID.FIGHT_BEAT_KINGSHAND;
            case 37:
                return std.Achievement_ID.FIGHT_BEAT_BEHEMOTH_NODAMAGE;
            case 38:
                return std.Achievement_ID.FIGHT_BEAT_BEHOLDER_NODAMAGE;
            case 39:
                return std.Achievement_ID.FIGHT_BEAT_BERSERK_NODAMAGE;
            case 40:
                return std.Achievement_ID.FIGHT_BEAT_KINGSHAND_NODAMAGE;
            case 41:
                return std.Achievement_ID.EQUIP_UNLOCK_10_WEAPONS;
            case 42:
                return std.Achievement_ID.EQUIP_UNLOCK_10_ACTIVES;
            case 43:
                return std.Achievement_ID.EQUIP_ENDGAME_YOLO;
            case 44:
                return std.Achievement_ID.EQUIP_ENDGAME_CURSEDSWORD;
            case 45:
                return std.Achievement_ID.EXPLO_GETBOSSRUNE_FIRST;
            case 46:
                return std.Achievement_ID.EXPLO_GETBOSSRUNE_SECOND;
            case 47:
                return std.Achievement_ID.EXPLO_GETBOSSRUNE_THIRD;
            case 48:
                return std.Achievement_ID.EXPLO_GETBOSSRUNE_FOURTH;
            case 49:
                return std.Achievement_ID.FEAT_ENDGAME_BOSSRUNE_1;
            case 50:
                return std.Achievement_ID.FEAT_ENDGAME_BOSSRUNE_2;
            case 51:
                return std.Achievement_ID.FEAT_ENDGAME_BOSSRUNE_3;
            case 52:
                return std.Achievement_ID.FEAT_ENDGAME_BOSSRUNE_4;
            case 53:
                return std.Achievement_ID.BIOME_REACHED_BEHOLDERPIT;
            case 54:
                return std.Achievement_ID.EXPLO_GETBOSSRUNE_FIFTH;
            case 55:
                return std.Achievement_ID.FIGHT_BEAT_GIANT;
            case 56:
                return std.Achievement_ID.FIGHT_BEAT_COLLECTOR;
            case 57:
                return std.Achievement_ID.BIOME_REACHED_CAVERN;
            case 58:
                return std.Achievement_ID.BIOME_REACHED_ASTROLAB;
            case 59:
                return std.Achievement_ID.BIOME_REACHED_GIANT;
            case 60:
                return std.Achievement_ID.BIOME_REACHED_OBSERVATORY;
            case 61:
                return std.Achievement_ID.FEAT_ENDGAME_BOSSRUNE_5;
            case 62:
                return std.Achievement_ID.FIGHT_BEAT_GIANT_NODAMAGE;
            case 63:
                return std.Achievement_ID.FIGHT_BEAT_COLLECTOR_NODAMAGE;
            case 64:
                return std.Achievement_ID.FIGHT_BEAT_MAMATICK;
            case 65:
                return std.Achievement_ID.FIGHT_BEAT_MAMATICK_NODAMAGE;
            case 66:
                return std.Achievement_ID.FEAT_ENDGAME_NOKILL_MUSHROOM_BOI;
            case 67:
                return std.Achievement_ID.FEAT_EXPLODE_MUSHROOM_BOI;
            case 68:
                return std.Achievement_ID.FEAT_SACRIFICE_MUSHROOM_BOI;
            case 69:
                return std.Achievement_ID.FEAT_PRISON_NOBREAK_DOOR;
            case 70:
                return std.Achievement_ID.BIOME_REACHED_GREENHOUSE;
            case 71:
                return std.Achievement_ID.BIOME_REACHED_SWAMP;
            case 72:
                return std.Achievement_ID.BIOME_REACHED_SWAMPHEART;
            case 73:
                return std.Achievement_ID.BIOME_REACHED_PRISONCORRUPT;
            case 74:
                return std.Achievement_ID.BIOME_REACHED_DISTILLERY;
            case 75:
                return std.Achievement_ID.FEAT_FINISHLEVEL_NOLAUNCHER;
            case 76:
                return std.Achievement_ID.FEAT_KILLWITH_BARREL;
            case 77:
                return std.Achievement_ID.BIOME_REACHED_GARDENER;
            case 78:
                return std.Achievement_ID.BIOME_REACHED_CLIFF;
            case 79:
                return std.Achievement_ID.BIOME_REACHED_TUMULUS;
            case 80:
                return std.Achievement_ID.FIGHT_BEAT_GARDENER_NOBOUNCE;
            case 81:
                return std.Achievement_ID.FIGHT_BEAT_GARDENER;
            case 82:
                return std.Achievement_ID.FIGHT_BEAT_GARDENER_NODAMAGE;
            case 83:
                return std.Achievement_ID.FEAT_NECROMANT_REVIVE_3_MOBS;
            case 84:
                return std.Achievement_ID.FEAT_FLYINGSWORD_JEALOUSY;
            case 85:
                return std.Achievement_ID.FEAT_LIGHTNING_WATER_KILL;
            case 86:
                return std.Achievement_ID.FEAT_COMBO_SICKLES;
            case 87:
                return std.Achievement_ID.FEAT_PENDULO_TRAP_KILL;
            case 88:
                return std.Achievement_ID.FEAT_COSTUME_REQUIRED;
            case 89:
                return std.Achievement_ID.BIOME_REACHED_SHIPWRECK;
            case 90:
                return std.Achievement_ID.BIOME_REACHED_LIGHTHOUSE;
            case 91:
                return std.Achievement_ID.BIOME_REACHED_QUEENARENA;
            case 92:
                return std.Achievement_ID.FIGHT_BEAT_QUEEN;
            case 93:
                return std.Achievement_ID.FIGHT_BEAT_QUEEN_NODAMAGE;
            case 94:
                return std.Achievement_ID.FIGHT_BEAT_QUEEN_FALL;
            case 95:
                return std.Achievement_ID.FIGHT_BEAT_QUEEN_CARDS;
            case 96:
                return std.Achievement_ID.FIGHT_BEAT_QUEEN_COSTUME;
            case 97:
                return std.Achievement_ID.FEAT_STAPHY_EVOLVE;
            case 98:
                return std.Achievement_ID.FEAT_KILL_PIRATE_CANNON;
            case 99:
                return std.Achievement_ID.FEAT_WRECKINGBALL_STRIKE;
            case 100:
                return std.Achievement_ID.FEAT_HANDHOOK_SPIKES;
            case 101:
                return std.Achievement_ID.FEAT_SHARK_WATER;
            case 102:
                return std.Achievement_ID.FEAT_SERVANT_COSTUME;
            case 103:
                return std.Achievement_ID.FEAT_TWO_PETS;
            case 104:
                return std.Achievement_ID.FEAT_STAPHY_KILL_STAPHY;
            case 105:
                return std.Achievement_ID.FIGHT_BEAT_AMAZONS;
            case 106:
                return std.Achievement_ID.FIGHT_BEAT_AMAZONS_NODAMAGE;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.Achievement_ID): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ctxOut28: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var ctxOut30: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var ctxOut36: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ctxOut38: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var ctxOut39: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var ctxOut40: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var ctxOut41: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var ctxOut42: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var ctxOut43: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var ctxOut44: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var ctxOut45: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var ctxOut46: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var ctxOut47: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var ctxOut48: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var ctxOut49: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var ctxOut50: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var ctxOut51: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos52: Int;
        var ctxOut52: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos53: Int;
        var ctxOut53: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos54: Int;
        var ctxOut54: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos55: Int;
        var ctxOut55: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos56: Int;
        var ctxOut56: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos57: Int;
        var ctxOut57: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos58: Int;
        var ctxOut58: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos59: Int;
        var ctxOut59: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos60: Int;
        var ctxOut60: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos61: Int;
        var ctxOut61: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos62: Int;
        var ctxOut62: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos63: Int;
        var ctxOut63: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos64: Int;
        var ctxOut64: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos65: Int;
        var ctxOut65: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos66: Int;
        var ctxOut66: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos67: Int;
        var ctxOut67: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos68: Int;
        var ctxOut68: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos69: Int;
        var ctxOut69: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos70: Int;
        var ctxOut70: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos71: Int;
        var ctxOut71: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos72: Int;
        var ctxOut72: haxe.io.BytesBuffer;
        var b73: hl.Bytes;
        var pos73: Int;
        var ctxOut73: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos74: Int;
        var ctxOut74: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos75: Int;
        var ctxOut75: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos76: Int;
        var ctxOut76: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos77: Int;
        var ctxOut77: haxe.io.BytesBuffer;
        var b78: hl.Bytes;
        var pos78: Int;
        var ctxOut78: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos79: Int;
        var ctxOut79: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos80: Int;
        var ctxOut80: haxe.io.BytesBuffer;
        var b81: hl.Bytes;
        var pos81: Int;
        var ctxOut81: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos82: Int;
        var ctxOut82: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos83: Int;
        var ctxOut83: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos84: Int;
        var ctxOut84: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos85: Int;
        var ctxOut85: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos86: Int;
        var ctxOut86: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos87: Int;
        var ctxOut87: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos88: Int;
        var ctxOut88: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos89: Int;
        var ctxOut89: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos90: Int;
        var ctxOut90: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos91: Int;
        var ctxOut91: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos92: Int;
        var ctxOut92: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos93: Int;
        var ctxOut93: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos94: Int;
        var ctxOut94: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos95: Int;
        var ctxOut95: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos96: Int;
        var ctxOut96: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos97: Int;
        var ctxOut97: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos98: Int;
        var ctxOut98: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos99: Int;
        var ctxOut99: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos100: Int;
        var ctxOut100: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos101: Int;
        var ctxOut101: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos102: Int;
        var ctxOut102: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos103: Int;
        var ctxOut103: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos104: Int;
        var ctxOut104: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos105: Int;
        var ctxOut105: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos106: Int;
        var ctxOut106: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos107: Int;
        var ctxOut107: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos108: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case BIOME_REACHED_COURTYARD:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case BIOME_REACHED_PRISONROOF:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case BIOME_REACHED_BRIDGE:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case BIOME_REACHED_OSSUARY:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case BIOME_REACHED_PRISONDEPTH:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case BIOME_REACHED_SEWERS:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case BIOME_REACHED_SEWERSDEPTH:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case BIOME_REACHED_STILTVILLAGE:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case BIOME_REACHED_CEMETERY:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case BIOME_REACHED_CRYPT:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case BIOME_REACHED_CLOCKTOWER:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
                case BIOME_REACHED_TOPCLOCKTOWER:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut13.b);
                    pos14 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos14 + 1;
                    b14[pos14] = 12;
                case BIOME_REACHED_ANCIENTTEMPLE:
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut14.b);
                    pos15 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos15 + 1;
                    b15[pos15] = 13;
                case BIOME_REACHED_CASTLE:
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut15.b);
                    pos16 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos16 + 1;
                    b16[pos16] = 14;
                case BIOME_REACHED_THRONE:
                    ctxOut16 = ctx.out;
                    if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                        (@:privateAccess ctxOut16.__expand(0));
                    }
                    b17 = (@:privateAccess ctxOut16.b);
                    pos17 = (@:privateAccess ctxOut16.pos);
                    @:privateAccess ctxOut16.pos = pos17 + 1;
                    b17[pos17] = 15;
                case EXPLO_GETRUNE_VINE:
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b18 = (@:privateAccess ctxOut17.b);
                    pos18 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos18 + 1;
                    b18[pos18] = 16;
                case EXPLO_GETRUNE_SCORING:
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b19 = (@:privateAccess ctxOut18.b);
                    pos19 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos19 + 1;
                    b19[pos19] = 17;
                case EXPLO_GETRUNE_TELEPORT:
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b20 = (@:privateAccess ctxOut19.b);
                    pos20 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos20 + 1;
                    b20[pos20] = 18;
                case EXPLO_GETRUNE_BREAKGROUND:
                    ctxOut20 = ctx.out;
                    if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                        (@:privateAccess ctxOut20.__expand(0));
                    }
                    b21 = (@:privateAccess ctxOut20.b);
                    pos21 = (@:privateAccess ctxOut20.pos);
                    @:privateAccess ctxOut20.pos = pos21 + 1;
                    b21[pos21] = 19;
                case EXPLO_GETRUNE_WALLGRAB:
                    ctxOut21 = ctx.out;
                    if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                        (@:privateAccess ctxOut21.__expand(0));
                    }
                    b22 = (@:privateAccess ctxOut21.b);
                    pos22 = (@:privateAccess ctxOut21.pos);
                    @:privateAccess ctxOut21.pos = pos22 + 1;
                    b22[pos22] = 20;
                case EXPLO_FIRST_TIMEDDOOR:
                    ctxOut22 = ctx.out;
                    if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                        (@:privateAccess ctxOut22.__expand(0));
                    }
                    b23 = (@:privateAccess ctxOut22.b);
                    pos23 = (@:privateAccess ctxOut22.pos);
                    @:privateAccess ctxOut22.pos = pos23 + 1;
                    b23[pos23] = 21;
                case EXPLO_FIRST_RIFTCHALLENGE:
                    ctxOut23 = ctx.out;
                    if ((@:privateAccess ctxOut23.pos) == (@:privateAccess ctxOut23.size)) {
                        (@:privateAccess ctxOut23.__expand(0));
                    }
                    b24 = (@:privateAccess ctxOut23.b);
                    pos24 = (@:privateAccess ctxOut23.pos);
                    @:privateAccess ctxOut23.pos = pos24 + 1;
                    b24[pos24] = 22;
                case EXPLO_FIRST_SECRETZONE:
                    ctxOut24 = ctx.out;
                    if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                        (@:privateAccess ctxOut24.__expand(0));
                    }
                    b25 = (@:privateAccess ctxOut24.b);
                    pos25 = (@:privateAccess ctxOut24.pos);
                    @:privateAccess ctxOut24.pos = pos25 + 1;
                    b25[pos25] = 23;
                case FEAT_KILLWITH_ELEVATOR:
                    ctxOut25 = ctx.out;
                    if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                        (@:privateAccess ctxOut25.__expand(0));
                    }
                    b26 = (@:privateAccess ctxOut25.b);
                    pos26 = (@:privateAccess ctxOut25.pos);
                    @:privateAccess ctxOut25.pos = pos26 + 1;
                    b26[pos26] = 24;
                case FEAT_KILLYOURSELF_ELEVATOR:
                    ctxOut26 = ctx.out;
                    if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                        (@:privateAccess ctxOut26.__expand(0));
                    }
                    b27 = (@:privateAccess ctxOut26.b);
                    pos27 = (@:privateAccess ctxOut26.pos);
                    @:privateAccess ctxOut26.pos = pos27 + 1;
                    b27[pos27] = 25;
                case FEAT_KILLYOURSELF_NOPE:
                    ctxOut27 = ctx.out;
                    if ((@:privateAccess ctxOut27.pos) == (@:privateAccess ctxOut27.size)) {
                        (@:privateAccess ctxOut27.__expand(0));
                    }
                    b28 = (@:privateAccess ctxOut27.b);
                    pos28 = (@:privateAccess ctxOut27.pos);
                    @:privateAccess ctxOut27.pos = pos28 + 1;
                    b28[pos28] = 26;
                case FEAT_DEATH_LOST_100_CELLS:
                    ctxOut28 = ctx.out;
                    if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                        (@:privateAccess ctxOut28.__expand(0));
                    }
                    b29 = (@:privateAccess ctxOut28.b);
                    pos29 = (@:privateAccess ctxOut28.pos);
                    @:privateAccess ctxOut28.pos = pos29 + 1;
                    b29[pos29] = 27;
                case FEAT_DIVE_SPIKES:
                    ctxOut29 = ctx.out;
                    if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                        (@:privateAccess ctxOut29.__expand(0));
                    }
                    b30 = (@:privateAccess ctxOut29.b);
                    pos30 = (@:privateAccess ctxOut29.pos);
                    @:privateAccess ctxOut29.pos = pos30 + 1;
                    b30[pos30] = 28;
                case FEAT_ENDGAME_STARTWEAPON:
                    ctxOut30 = ctx.out;
                    if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                        (@:privateAccess ctxOut30.__expand(0));
                    }
                    b31 = (@:privateAccess ctxOut30.b);
                    pos31 = (@:privateAccess ctxOut30.pos);
                    @:privateAccess ctxOut30.pos = pos31 + 1;
                    b31[pos31] = 29;
                case FEAT_SURVIVE_CURSE:
                    ctxOut31 = ctx.out;
                    if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                        (@:privateAccess ctxOut31.__expand(0));
                    }
                    b32 = (@:privateAccess ctxOut31.b);
                    pos32 = (@:privateAccess ctxOut31.pos);
                    @:privateAccess ctxOut31.pos = pos32 + 1;
                    b32[pos32] = 30;
                case FEAT_COMPLETE_1_DAILYRUN:
                    ctxOut32 = ctx.out;
                    if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                        (@:privateAccess ctxOut32.__expand(0));
                    }
                    b33 = (@:privateAccess ctxOut32.b);
                    pos33 = (@:privateAccess ctxOut32.pos);
                    @:privateAccess ctxOut32.pos = pos33 + 1;
                    b33[pos33] = 31;
                case FIGHT_BEAT_100_ELITES:
                    ctxOut33 = ctx.out;
                    if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                        (@:privateAccess ctxOut33.__expand(0));
                    }
                    b34 = (@:privateAccess ctxOut33.b);
                    pos34 = (@:privateAccess ctxOut33.pos);
                    @:privateAccess ctxOut33.pos = pos34 + 1;
                    b34[pos34] = 32;
                case FIGHT_BEAT_BEHEMOTH:
                    ctxOut34 = ctx.out;
                    if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                        (@:privateAccess ctxOut34.__expand(0));
                    }
                    b35 = (@:privateAccess ctxOut34.b);
                    pos35 = (@:privateAccess ctxOut34.pos);
                    @:privateAccess ctxOut34.pos = pos35 + 1;
                    b35[pos35] = 33;
                case FIGHT_BEAT_BEHOLDER:
                    ctxOut35 = ctx.out;
                    if ((@:privateAccess ctxOut35.pos) == (@:privateAccess ctxOut35.size)) {
                        (@:privateAccess ctxOut35.__expand(0));
                    }
                    b36 = (@:privateAccess ctxOut35.b);
                    pos36 = (@:privateAccess ctxOut35.pos);
                    @:privateAccess ctxOut35.pos = pos36 + 1;
                    b36[pos36] = 34;
                case FIGHT_BEAT_BERSERK:
                    ctxOut36 = ctx.out;
                    if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                        (@:privateAccess ctxOut36.__expand(0));
                    }
                    b37 = (@:privateAccess ctxOut36.b);
                    pos37 = (@:privateAccess ctxOut36.pos);
                    @:privateAccess ctxOut36.pos = pos37 + 1;
                    b37[pos37] = 35;
                case FIGHT_BEAT_KINGSHAND:
                    ctxOut37 = ctx.out;
                    if ((@:privateAccess ctxOut37.pos) == (@:privateAccess ctxOut37.size)) {
                        (@:privateAccess ctxOut37.__expand(0));
                    }
                    b38 = (@:privateAccess ctxOut37.b);
                    pos38 = (@:privateAccess ctxOut37.pos);
                    @:privateAccess ctxOut37.pos = pos38 + 1;
                    b38[pos38] = 36;
                case FIGHT_BEAT_BEHEMOTH_NODAMAGE:
                    ctxOut38 = ctx.out;
                    if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                        (@:privateAccess ctxOut38.__expand(0));
                    }
                    b39 = (@:privateAccess ctxOut38.b);
                    pos39 = (@:privateAccess ctxOut38.pos);
                    @:privateAccess ctxOut38.pos = pos39 + 1;
                    b39[pos39] = 37;
                case FIGHT_BEAT_BEHOLDER_NODAMAGE:
                    ctxOut39 = ctx.out;
                    if ((@:privateAccess ctxOut39.pos) == (@:privateAccess ctxOut39.size)) {
                        (@:privateAccess ctxOut39.__expand(0));
                    }
                    b40 = (@:privateAccess ctxOut39.b);
                    pos40 = (@:privateAccess ctxOut39.pos);
                    @:privateAccess ctxOut39.pos = pos40 + 1;
                    b40[pos40] = 38;
                case FIGHT_BEAT_BERSERK_NODAMAGE:
                    ctxOut40 = ctx.out;
                    if ((@:privateAccess ctxOut40.pos) == (@:privateAccess ctxOut40.size)) {
                        (@:privateAccess ctxOut40.__expand(0));
                    }
                    b41 = (@:privateAccess ctxOut40.b);
                    pos41 = (@:privateAccess ctxOut40.pos);
                    @:privateAccess ctxOut40.pos = pos41 + 1;
                    b41[pos41] = 39;
                case FIGHT_BEAT_KINGSHAND_NODAMAGE:
                    ctxOut41 = ctx.out;
                    if ((@:privateAccess ctxOut41.pos) == (@:privateAccess ctxOut41.size)) {
                        (@:privateAccess ctxOut41.__expand(0));
                    }
                    b42 = (@:privateAccess ctxOut41.b);
                    pos42 = (@:privateAccess ctxOut41.pos);
                    @:privateAccess ctxOut41.pos = pos42 + 1;
                    b42[pos42] = 40;
                case EQUIP_UNLOCK_10_WEAPONS:
                    ctxOut42 = ctx.out;
                    if ((@:privateAccess ctxOut42.pos) == (@:privateAccess ctxOut42.size)) {
                        (@:privateAccess ctxOut42.__expand(0));
                    }
                    b43 = (@:privateAccess ctxOut42.b);
                    pos43 = (@:privateAccess ctxOut42.pos);
                    @:privateAccess ctxOut42.pos = pos43 + 1;
                    b43[pos43] = 41;
                case EQUIP_UNLOCK_10_ACTIVES:
                    ctxOut43 = ctx.out;
                    if ((@:privateAccess ctxOut43.pos) == (@:privateAccess ctxOut43.size)) {
                        (@:privateAccess ctxOut43.__expand(0));
                    }
                    b44 = (@:privateAccess ctxOut43.b);
                    pos44 = (@:privateAccess ctxOut43.pos);
                    @:privateAccess ctxOut43.pos = pos44 + 1;
                    b44[pos44] = 42;
                case EQUIP_ENDGAME_YOLO:
                    ctxOut44 = ctx.out;
                    if ((@:privateAccess ctxOut44.pos) == (@:privateAccess ctxOut44.size)) {
                        (@:privateAccess ctxOut44.__expand(0));
                    }
                    b45 = (@:privateAccess ctxOut44.b);
                    pos45 = (@:privateAccess ctxOut44.pos);
                    @:privateAccess ctxOut44.pos = pos45 + 1;
                    b45[pos45] = 43;
                case EQUIP_ENDGAME_CURSEDSWORD:
                    ctxOut45 = ctx.out;
                    if ((@:privateAccess ctxOut45.pos) == (@:privateAccess ctxOut45.size)) {
                        (@:privateAccess ctxOut45.__expand(0));
                    }
                    b46 = (@:privateAccess ctxOut45.b);
                    pos46 = (@:privateAccess ctxOut45.pos);
                    @:privateAccess ctxOut45.pos = pos46 + 1;
                    b46[pos46] = 44;
                case EXPLO_GETBOSSRUNE_FIRST:
                    ctxOut46 = ctx.out;
                    if ((@:privateAccess ctxOut46.pos) == (@:privateAccess ctxOut46.size)) {
                        (@:privateAccess ctxOut46.__expand(0));
                    }
                    b47 = (@:privateAccess ctxOut46.b);
                    pos47 = (@:privateAccess ctxOut46.pos);
                    @:privateAccess ctxOut46.pos = pos47 + 1;
                    b47[pos47] = 45;
                case EXPLO_GETBOSSRUNE_SECOND:
                    ctxOut47 = ctx.out;
                    if ((@:privateAccess ctxOut47.pos) == (@:privateAccess ctxOut47.size)) {
                        (@:privateAccess ctxOut47.__expand(0));
                    }
                    b48 = (@:privateAccess ctxOut47.b);
                    pos48 = (@:privateAccess ctxOut47.pos);
                    @:privateAccess ctxOut47.pos = pos48 + 1;
                    b48[pos48] = 46;
                case EXPLO_GETBOSSRUNE_THIRD:
                    ctxOut48 = ctx.out;
                    if ((@:privateAccess ctxOut48.pos) == (@:privateAccess ctxOut48.size)) {
                        (@:privateAccess ctxOut48.__expand(0));
                    }
                    b49 = (@:privateAccess ctxOut48.b);
                    pos49 = (@:privateAccess ctxOut48.pos);
                    @:privateAccess ctxOut48.pos = pos49 + 1;
                    b49[pos49] = 47;
                case EXPLO_GETBOSSRUNE_FOURTH:
                    ctxOut49 = ctx.out;
                    if ((@:privateAccess ctxOut49.pos) == (@:privateAccess ctxOut49.size)) {
                        (@:privateAccess ctxOut49.__expand(0));
                    }
                    b50 = (@:privateAccess ctxOut49.b);
                    pos50 = (@:privateAccess ctxOut49.pos);
                    @:privateAccess ctxOut49.pos = pos50 + 1;
                    b50[pos50] = 48;
                case FEAT_ENDGAME_BOSSRUNE_1:
                    ctxOut50 = ctx.out;
                    if ((@:privateAccess ctxOut50.pos) == (@:privateAccess ctxOut50.size)) {
                        (@:privateAccess ctxOut50.__expand(0));
                    }
                    b51 = (@:privateAccess ctxOut50.b);
                    pos51 = (@:privateAccess ctxOut50.pos);
                    @:privateAccess ctxOut50.pos = pos51 + 1;
                    b51[pos51] = 49;
                case FEAT_ENDGAME_BOSSRUNE_2:
                    ctxOut51 = ctx.out;
                    if ((@:privateAccess ctxOut51.pos) == (@:privateAccess ctxOut51.size)) {
                        (@:privateAccess ctxOut51.__expand(0));
                    }
                    b52 = (@:privateAccess ctxOut51.b);
                    pos52 = (@:privateAccess ctxOut51.pos);
                    @:privateAccess ctxOut51.pos = pos52 + 1;
                    b52[pos52] = 50;
                case FEAT_ENDGAME_BOSSRUNE_3:
                    ctxOut52 = ctx.out;
                    if ((@:privateAccess ctxOut52.pos) == (@:privateAccess ctxOut52.size)) {
                        (@:privateAccess ctxOut52.__expand(0));
                    }
                    b53 = (@:privateAccess ctxOut52.b);
                    pos53 = (@:privateAccess ctxOut52.pos);
                    @:privateAccess ctxOut52.pos = pos53 + 1;
                    b53[pos53] = 51;
                case FEAT_ENDGAME_BOSSRUNE_4:
                    ctxOut53 = ctx.out;
                    if ((@:privateAccess ctxOut53.pos) == (@:privateAccess ctxOut53.size)) {
                        (@:privateAccess ctxOut53.__expand(0));
                    }
                    b54 = (@:privateAccess ctxOut53.b);
                    pos54 = (@:privateAccess ctxOut53.pos);
                    @:privateAccess ctxOut53.pos = pos54 + 1;
                    b54[pos54] = 52;
                case BIOME_REACHED_BEHOLDERPIT:
                    ctxOut54 = ctx.out;
                    if ((@:privateAccess ctxOut54.pos) == (@:privateAccess ctxOut54.size)) {
                        (@:privateAccess ctxOut54.__expand(0));
                    }
                    b55 = (@:privateAccess ctxOut54.b);
                    pos55 = (@:privateAccess ctxOut54.pos);
                    @:privateAccess ctxOut54.pos = pos55 + 1;
                    b55[pos55] = 53;
                case EXPLO_GETBOSSRUNE_FIFTH:
                    ctxOut55 = ctx.out;
                    if ((@:privateAccess ctxOut55.pos) == (@:privateAccess ctxOut55.size)) {
                        (@:privateAccess ctxOut55.__expand(0));
                    }
                    b56 = (@:privateAccess ctxOut55.b);
                    pos56 = (@:privateAccess ctxOut55.pos);
                    @:privateAccess ctxOut55.pos = pos56 + 1;
                    b56[pos56] = 54;
                case FIGHT_BEAT_GIANT:
                    ctxOut56 = ctx.out;
                    if ((@:privateAccess ctxOut56.pos) == (@:privateAccess ctxOut56.size)) {
                        (@:privateAccess ctxOut56.__expand(0));
                    }
                    b57 = (@:privateAccess ctxOut56.b);
                    pos57 = (@:privateAccess ctxOut56.pos);
                    @:privateAccess ctxOut56.pos = pos57 + 1;
                    b57[pos57] = 55;
                case FIGHT_BEAT_COLLECTOR:
                    ctxOut57 = ctx.out;
                    if ((@:privateAccess ctxOut57.pos) == (@:privateAccess ctxOut57.size)) {
                        (@:privateAccess ctxOut57.__expand(0));
                    }
                    b58 = (@:privateAccess ctxOut57.b);
                    pos58 = (@:privateAccess ctxOut57.pos);
                    @:privateAccess ctxOut57.pos = pos58 + 1;
                    b58[pos58] = 56;
                case BIOME_REACHED_CAVERN:
                    ctxOut58 = ctx.out;
                    if ((@:privateAccess ctxOut58.pos) == (@:privateAccess ctxOut58.size)) {
                        (@:privateAccess ctxOut58.__expand(0));
                    }
                    b59 = (@:privateAccess ctxOut58.b);
                    pos59 = (@:privateAccess ctxOut58.pos);
                    @:privateAccess ctxOut58.pos = pos59 + 1;
                    b59[pos59] = 57;
                case BIOME_REACHED_ASTROLAB:
                    ctxOut59 = ctx.out;
                    if ((@:privateAccess ctxOut59.pos) == (@:privateAccess ctxOut59.size)) {
                        (@:privateAccess ctxOut59.__expand(0));
                    }
                    b60 = (@:privateAccess ctxOut59.b);
                    pos60 = (@:privateAccess ctxOut59.pos);
                    @:privateAccess ctxOut59.pos = pos60 + 1;
                    b60[pos60] = 58;
                case BIOME_REACHED_GIANT:
                    ctxOut60 = ctx.out;
                    if ((@:privateAccess ctxOut60.pos) == (@:privateAccess ctxOut60.size)) {
                        (@:privateAccess ctxOut60.__expand(0));
                    }
                    b61 = (@:privateAccess ctxOut60.b);
                    pos61 = (@:privateAccess ctxOut60.pos);
                    @:privateAccess ctxOut60.pos = pos61 + 1;
                    b61[pos61] = 59;
                case BIOME_REACHED_OBSERVATORY:
                    ctxOut61 = ctx.out;
                    if ((@:privateAccess ctxOut61.pos) == (@:privateAccess ctxOut61.size)) {
                        (@:privateAccess ctxOut61.__expand(0));
                    }
                    b62 = (@:privateAccess ctxOut61.b);
                    pos62 = (@:privateAccess ctxOut61.pos);
                    @:privateAccess ctxOut61.pos = pos62 + 1;
                    b62[pos62] = 60;
                case FEAT_ENDGAME_BOSSRUNE_5:
                    ctxOut62 = ctx.out;
                    if ((@:privateAccess ctxOut62.pos) == (@:privateAccess ctxOut62.size)) {
                        (@:privateAccess ctxOut62.__expand(0));
                    }
                    b63 = (@:privateAccess ctxOut62.b);
                    pos63 = (@:privateAccess ctxOut62.pos);
                    @:privateAccess ctxOut62.pos = pos63 + 1;
                    b63[pos63] = 61;
                case FIGHT_BEAT_GIANT_NODAMAGE:
                    ctxOut63 = ctx.out;
                    if ((@:privateAccess ctxOut63.pos) == (@:privateAccess ctxOut63.size)) {
                        (@:privateAccess ctxOut63.__expand(0));
                    }
                    b64 = (@:privateAccess ctxOut63.b);
                    pos64 = (@:privateAccess ctxOut63.pos);
                    @:privateAccess ctxOut63.pos = pos64 + 1;
                    b64[pos64] = 62;
                case FIGHT_BEAT_COLLECTOR_NODAMAGE:
                    ctxOut64 = ctx.out;
                    if ((@:privateAccess ctxOut64.pos) == (@:privateAccess ctxOut64.size)) {
                        (@:privateAccess ctxOut64.__expand(0));
                    }
                    b65 = (@:privateAccess ctxOut64.b);
                    pos65 = (@:privateAccess ctxOut64.pos);
                    @:privateAccess ctxOut64.pos = pos65 + 1;
                    b65[pos65] = 63;
                case FIGHT_BEAT_MAMATICK:
                    ctxOut65 = ctx.out;
                    if ((@:privateAccess ctxOut65.pos) == (@:privateAccess ctxOut65.size)) {
                        (@:privateAccess ctxOut65.__expand(0));
                    }
                    b66 = (@:privateAccess ctxOut65.b);
                    pos66 = (@:privateAccess ctxOut65.pos);
                    @:privateAccess ctxOut65.pos = pos66 + 1;
                    b66[pos66] = 64;
                case FIGHT_BEAT_MAMATICK_NODAMAGE:
                    ctxOut66 = ctx.out;
                    if ((@:privateAccess ctxOut66.pos) == (@:privateAccess ctxOut66.size)) {
                        (@:privateAccess ctxOut66.__expand(0));
                    }
                    b67 = (@:privateAccess ctxOut66.b);
                    pos67 = (@:privateAccess ctxOut66.pos);
                    @:privateAccess ctxOut66.pos = pos67 + 1;
                    b67[pos67] = 65;
                case FEAT_ENDGAME_NOKILL_MUSHROOM_BOI:
                    ctxOut67 = ctx.out;
                    if ((@:privateAccess ctxOut67.pos) == (@:privateAccess ctxOut67.size)) {
                        (@:privateAccess ctxOut67.__expand(0));
                    }
                    b68 = (@:privateAccess ctxOut67.b);
                    pos68 = (@:privateAccess ctxOut67.pos);
                    @:privateAccess ctxOut67.pos = pos68 + 1;
                    b68[pos68] = 66;
                case FEAT_EXPLODE_MUSHROOM_BOI:
                    ctxOut68 = ctx.out;
                    if ((@:privateAccess ctxOut68.pos) == (@:privateAccess ctxOut68.size)) {
                        (@:privateAccess ctxOut68.__expand(0));
                    }
                    b69 = (@:privateAccess ctxOut68.b);
                    pos69 = (@:privateAccess ctxOut68.pos);
                    @:privateAccess ctxOut68.pos = pos69 + 1;
                    b69[pos69] = 67;
                case FEAT_SACRIFICE_MUSHROOM_BOI:
                    ctxOut69 = ctx.out;
                    if ((@:privateAccess ctxOut69.pos) == (@:privateAccess ctxOut69.size)) {
                        (@:privateAccess ctxOut69.__expand(0));
                    }
                    b70 = (@:privateAccess ctxOut69.b);
                    pos70 = (@:privateAccess ctxOut69.pos);
                    @:privateAccess ctxOut69.pos = pos70 + 1;
                    b70[pos70] = 68;
                case FEAT_PRISON_NOBREAK_DOOR:
                    ctxOut70 = ctx.out;
                    if ((@:privateAccess ctxOut70.pos) == (@:privateAccess ctxOut70.size)) {
                        (@:privateAccess ctxOut70.__expand(0));
                    }
                    b71 = (@:privateAccess ctxOut70.b);
                    pos71 = (@:privateAccess ctxOut70.pos);
                    @:privateAccess ctxOut70.pos = pos71 + 1;
                    b71[pos71] = 69;
                case BIOME_REACHED_GREENHOUSE:
                    ctxOut71 = ctx.out;
                    if ((@:privateAccess ctxOut71.pos) == (@:privateAccess ctxOut71.size)) {
                        (@:privateAccess ctxOut71.__expand(0));
                    }
                    b72 = (@:privateAccess ctxOut71.b);
                    pos72 = (@:privateAccess ctxOut71.pos);
                    @:privateAccess ctxOut71.pos = pos72 + 1;
                    b72[pos72] = 70;
                case BIOME_REACHED_SWAMP:
                    ctxOut72 = ctx.out;
                    if ((@:privateAccess ctxOut72.pos) == (@:privateAccess ctxOut72.size)) {
                        (@:privateAccess ctxOut72.__expand(0));
                    }
                    b73 = (@:privateAccess ctxOut72.b);
                    pos73 = (@:privateAccess ctxOut72.pos);
                    @:privateAccess ctxOut72.pos = pos73 + 1;
                    b73[pos73] = 71;
                case BIOME_REACHED_SWAMPHEART:
                    ctxOut73 = ctx.out;
                    if ((@:privateAccess ctxOut73.pos) == (@:privateAccess ctxOut73.size)) {
                        (@:privateAccess ctxOut73.__expand(0));
                    }
                    b74 = (@:privateAccess ctxOut73.b);
                    pos74 = (@:privateAccess ctxOut73.pos);
                    @:privateAccess ctxOut73.pos = pos74 + 1;
                    b74[pos74] = 72;
                case BIOME_REACHED_PRISONCORRUPT:
                    ctxOut74 = ctx.out;
                    if ((@:privateAccess ctxOut74.pos) == (@:privateAccess ctxOut74.size)) {
                        (@:privateAccess ctxOut74.__expand(0));
                    }
                    b75 = (@:privateAccess ctxOut74.b);
                    pos75 = (@:privateAccess ctxOut74.pos);
                    @:privateAccess ctxOut74.pos = pos75 + 1;
                    b75[pos75] = 73;
                case BIOME_REACHED_DISTILLERY:
                    ctxOut75 = ctx.out;
                    if ((@:privateAccess ctxOut75.pos) == (@:privateAccess ctxOut75.size)) {
                        (@:privateAccess ctxOut75.__expand(0));
                    }
                    b76 = (@:privateAccess ctxOut75.b);
                    pos76 = (@:privateAccess ctxOut75.pos);
                    @:privateAccess ctxOut75.pos = pos76 + 1;
                    b76[pos76] = 74;
                case FEAT_FINISHLEVEL_NOLAUNCHER:
                    ctxOut76 = ctx.out;
                    if ((@:privateAccess ctxOut76.pos) == (@:privateAccess ctxOut76.size)) {
                        (@:privateAccess ctxOut76.__expand(0));
                    }
                    b77 = (@:privateAccess ctxOut76.b);
                    pos77 = (@:privateAccess ctxOut76.pos);
                    @:privateAccess ctxOut76.pos = pos77 + 1;
                    b77[pos77] = 75;
                case FEAT_KILLWITH_BARREL:
                    ctxOut77 = ctx.out;
                    if ((@:privateAccess ctxOut77.pos) == (@:privateAccess ctxOut77.size)) {
                        (@:privateAccess ctxOut77.__expand(0));
                    }
                    b78 = (@:privateAccess ctxOut77.b);
                    pos78 = (@:privateAccess ctxOut77.pos);
                    @:privateAccess ctxOut77.pos = pos78 + 1;
                    b78[pos78] = 76;
                case BIOME_REACHED_GARDENER:
                    ctxOut78 = ctx.out;
                    if ((@:privateAccess ctxOut78.pos) == (@:privateAccess ctxOut78.size)) {
                        (@:privateAccess ctxOut78.__expand(0));
                    }
                    b79 = (@:privateAccess ctxOut78.b);
                    pos79 = (@:privateAccess ctxOut78.pos);
                    @:privateAccess ctxOut78.pos = pos79 + 1;
                    b79[pos79] = 77;
                case BIOME_REACHED_CLIFF:
                    ctxOut79 = ctx.out;
                    if ((@:privateAccess ctxOut79.pos) == (@:privateAccess ctxOut79.size)) {
                        (@:privateAccess ctxOut79.__expand(0));
                    }
                    b80 = (@:privateAccess ctxOut79.b);
                    pos80 = (@:privateAccess ctxOut79.pos);
                    @:privateAccess ctxOut79.pos = pos80 + 1;
                    b80[pos80] = 78;
                case BIOME_REACHED_TUMULUS:
                    ctxOut80 = ctx.out;
                    if ((@:privateAccess ctxOut80.pos) == (@:privateAccess ctxOut80.size)) {
                        (@:privateAccess ctxOut80.__expand(0));
                    }
                    b81 = (@:privateAccess ctxOut80.b);
                    pos81 = (@:privateAccess ctxOut80.pos);
                    @:privateAccess ctxOut80.pos = pos81 + 1;
                    b81[pos81] = 79;
                case FIGHT_BEAT_GARDENER_NOBOUNCE:
                    ctxOut81 = ctx.out;
                    if ((@:privateAccess ctxOut81.pos) == (@:privateAccess ctxOut81.size)) {
                        (@:privateAccess ctxOut81.__expand(0));
                    }
                    b82 = (@:privateAccess ctxOut81.b);
                    pos82 = (@:privateAccess ctxOut81.pos);
                    @:privateAccess ctxOut81.pos = pos82 + 1;
                    b82[pos82] = 80;
                case FIGHT_BEAT_GARDENER:
                    ctxOut82 = ctx.out;
                    if ((@:privateAccess ctxOut82.pos) == (@:privateAccess ctxOut82.size)) {
                        (@:privateAccess ctxOut82.__expand(0));
                    }
                    b83 = (@:privateAccess ctxOut82.b);
                    pos83 = (@:privateAccess ctxOut82.pos);
                    @:privateAccess ctxOut82.pos = pos83 + 1;
                    b83[pos83] = 81;
                case FIGHT_BEAT_GARDENER_NODAMAGE:
                    ctxOut83 = ctx.out;
                    if ((@:privateAccess ctxOut83.pos) == (@:privateAccess ctxOut83.size)) {
                        (@:privateAccess ctxOut83.__expand(0));
                    }
                    b84 = (@:privateAccess ctxOut83.b);
                    pos84 = (@:privateAccess ctxOut83.pos);
                    @:privateAccess ctxOut83.pos = pos84 + 1;
                    b84[pos84] = 82;
                case FEAT_NECROMANT_REVIVE_3_MOBS:
                    ctxOut84 = ctx.out;
                    if ((@:privateAccess ctxOut84.pos) == (@:privateAccess ctxOut84.size)) {
                        (@:privateAccess ctxOut84.__expand(0));
                    }
                    b85 = (@:privateAccess ctxOut84.b);
                    pos85 = (@:privateAccess ctxOut84.pos);
                    @:privateAccess ctxOut84.pos = pos85 + 1;
                    b85[pos85] = 83;
                case FEAT_FLYINGSWORD_JEALOUSY:
                    ctxOut85 = ctx.out;
                    if ((@:privateAccess ctxOut85.pos) == (@:privateAccess ctxOut85.size)) {
                        (@:privateAccess ctxOut85.__expand(0));
                    }
                    b86 = (@:privateAccess ctxOut85.b);
                    pos86 = (@:privateAccess ctxOut85.pos);
                    @:privateAccess ctxOut85.pos = pos86 + 1;
                    b86[pos86] = 84;
                case FEAT_LIGHTNING_WATER_KILL:
                    ctxOut86 = ctx.out;
                    if ((@:privateAccess ctxOut86.pos) == (@:privateAccess ctxOut86.size)) {
                        (@:privateAccess ctxOut86.__expand(0));
                    }
                    b87 = (@:privateAccess ctxOut86.b);
                    pos87 = (@:privateAccess ctxOut86.pos);
                    @:privateAccess ctxOut86.pos = pos87 + 1;
                    b87[pos87] = 85;
                case FEAT_COMBO_SICKLES:
                    ctxOut87 = ctx.out;
                    if ((@:privateAccess ctxOut87.pos) == (@:privateAccess ctxOut87.size)) {
                        (@:privateAccess ctxOut87.__expand(0));
                    }
                    b88 = (@:privateAccess ctxOut87.b);
                    pos88 = (@:privateAccess ctxOut87.pos);
                    @:privateAccess ctxOut87.pos = pos88 + 1;
                    b88[pos88] = 86;
                case FEAT_PENDULO_TRAP_KILL:
                    ctxOut88 = ctx.out;
                    if ((@:privateAccess ctxOut88.pos) == (@:privateAccess ctxOut88.size)) {
                        (@:privateAccess ctxOut88.__expand(0));
                    }
                    b89 = (@:privateAccess ctxOut88.b);
                    pos89 = (@:privateAccess ctxOut88.pos);
                    @:privateAccess ctxOut88.pos = pos89 + 1;
                    b89[pos89] = 87;
                case FEAT_COSTUME_REQUIRED:
                    ctxOut89 = ctx.out;
                    if ((@:privateAccess ctxOut89.pos) == (@:privateAccess ctxOut89.size)) {
                        (@:privateAccess ctxOut89.__expand(0));
                    }
                    b90 = (@:privateAccess ctxOut89.b);
                    pos90 = (@:privateAccess ctxOut89.pos);
                    @:privateAccess ctxOut89.pos = pos90 + 1;
                    b90[pos90] = 88;
                case BIOME_REACHED_SHIPWRECK:
                    ctxOut90 = ctx.out;
                    if ((@:privateAccess ctxOut90.pos) == (@:privateAccess ctxOut90.size)) {
                        (@:privateAccess ctxOut90.__expand(0));
                    }
                    b91 = (@:privateAccess ctxOut90.b);
                    pos91 = (@:privateAccess ctxOut90.pos);
                    @:privateAccess ctxOut90.pos = pos91 + 1;
                    b91[pos91] = 89;
                case BIOME_REACHED_LIGHTHOUSE:
                    ctxOut91 = ctx.out;
                    if ((@:privateAccess ctxOut91.pos) == (@:privateAccess ctxOut91.size)) {
                        (@:privateAccess ctxOut91.__expand(0));
                    }
                    b92 = (@:privateAccess ctxOut91.b);
                    pos92 = (@:privateAccess ctxOut91.pos);
                    @:privateAccess ctxOut91.pos = pos92 + 1;
                    b92[pos92] = 90;
                case BIOME_REACHED_QUEENARENA:
                    ctxOut92 = ctx.out;
                    if ((@:privateAccess ctxOut92.pos) == (@:privateAccess ctxOut92.size)) {
                        (@:privateAccess ctxOut92.__expand(0));
                    }
                    b93 = (@:privateAccess ctxOut92.b);
                    pos93 = (@:privateAccess ctxOut92.pos);
                    @:privateAccess ctxOut92.pos = pos93 + 1;
                    b93[pos93] = 91;
                case FIGHT_BEAT_QUEEN:
                    ctxOut93 = ctx.out;
                    if ((@:privateAccess ctxOut93.pos) == (@:privateAccess ctxOut93.size)) {
                        (@:privateAccess ctxOut93.__expand(0));
                    }
                    b94 = (@:privateAccess ctxOut93.b);
                    pos94 = (@:privateAccess ctxOut93.pos);
                    @:privateAccess ctxOut93.pos = pos94 + 1;
                    b94[pos94] = 92;
                case FIGHT_BEAT_QUEEN_NODAMAGE:
                    ctxOut94 = ctx.out;
                    if ((@:privateAccess ctxOut94.pos) == (@:privateAccess ctxOut94.size)) {
                        (@:privateAccess ctxOut94.__expand(0));
                    }
                    b95 = (@:privateAccess ctxOut94.b);
                    pos95 = (@:privateAccess ctxOut94.pos);
                    @:privateAccess ctxOut94.pos = pos95 + 1;
                    b95[pos95] = 93;
                case FIGHT_BEAT_QUEEN_FALL:
                    ctxOut95 = ctx.out;
                    if ((@:privateAccess ctxOut95.pos) == (@:privateAccess ctxOut95.size)) {
                        (@:privateAccess ctxOut95.__expand(0));
                    }
                    b96 = (@:privateAccess ctxOut95.b);
                    pos96 = (@:privateAccess ctxOut95.pos);
                    @:privateAccess ctxOut95.pos = pos96 + 1;
                    b96[pos96] = 94;
                case FIGHT_BEAT_QUEEN_CARDS:
                    ctxOut96 = ctx.out;
                    if ((@:privateAccess ctxOut96.pos) == (@:privateAccess ctxOut96.size)) {
                        (@:privateAccess ctxOut96.__expand(0));
                    }
                    b97 = (@:privateAccess ctxOut96.b);
                    pos97 = (@:privateAccess ctxOut96.pos);
                    @:privateAccess ctxOut96.pos = pos97 + 1;
                    b97[pos97] = 95;
                case FIGHT_BEAT_QUEEN_COSTUME:
                    ctxOut97 = ctx.out;
                    if ((@:privateAccess ctxOut97.pos) == (@:privateAccess ctxOut97.size)) {
                        (@:privateAccess ctxOut97.__expand(0));
                    }
                    b98 = (@:privateAccess ctxOut97.b);
                    pos98 = (@:privateAccess ctxOut97.pos);
                    @:privateAccess ctxOut97.pos = pos98 + 1;
                    b98[pos98] = 96;
                case FEAT_STAPHY_EVOLVE:
                    ctxOut98 = ctx.out;
                    if ((@:privateAccess ctxOut98.pos) == (@:privateAccess ctxOut98.size)) {
                        (@:privateAccess ctxOut98.__expand(0));
                    }
                    b99 = (@:privateAccess ctxOut98.b);
                    pos99 = (@:privateAccess ctxOut98.pos);
                    @:privateAccess ctxOut98.pos = pos99 + 1;
                    b99[pos99] = 97;
                case FEAT_KILL_PIRATE_CANNON:
                    ctxOut99 = ctx.out;
                    if ((@:privateAccess ctxOut99.pos) == (@:privateAccess ctxOut99.size)) {
                        (@:privateAccess ctxOut99.__expand(0));
                    }
                    b100 = (@:privateAccess ctxOut99.b);
                    pos100 = (@:privateAccess ctxOut99.pos);
                    @:privateAccess ctxOut99.pos = pos100 + 1;
                    b100[pos100] = 98;
                case FEAT_WRECKINGBALL_STRIKE:
                    ctxOut100 = ctx.out;
                    if ((@:privateAccess ctxOut100.pos) == (@:privateAccess ctxOut100.size)) {
                        (@:privateAccess ctxOut100.__expand(0));
                    }
                    b101 = (@:privateAccess ctxOut100.b);
                    pos101 = (@:privateAccess ctxOut100.pos);
                    @:privateAccess ctxOut100.pos = pos101 + 1;
                    b101[pos101] = 99;
                case FEAT_HANDHOOK_SPIKES:
                    ctxOut101 = ctx.out;
                    if ((@:privateAccess ctxOut101.pos) == (@:privateAccess ctxOut101.size)) {
                        (@:privateAccess ctxOut101.__expand(0));
                    }
                    b102 = (@:privateAccess ctxOut101.b);
                    pos102 = (@:privateAccess ctxOut101.pos);
                    @:privateAccess ctxOut101.pos = pos102 + 1;
                    b102[pos102] = 100;
                case FEAT_SHARK_WATER:
                    ctxOut102 = ctx.out;
                    if ((@:privateAccess ctxOut102.pos) == (@:privateAccess ctxOut102.size)) {
                        (@:privateAccess ctxOut102.__expand(0));
                    }
                    b103 = (@:privateAccess ctxOut102.b);
                    pos103 = (@:privateAccess ctxOut102.pos);
                    @:privateAccess ctxOut102.pos = pos103 + 1;
                    b103[pos103] = 101;
                case FEAT_SERVANT_COSTUME:
                    ctxOut103 = ctx.out;
                    if ((@:privateAccess ctxOut103.pos) == (@:privateAccess ctxOut103.size)) {
                        (@:privateAccess ctxOut103.__expand(0));
                    }
                    b104 = (@:privateAccess ctxOut103.b);
                    pos104 = (@:privateAccess ctxOut103.pos);
                    @:privateAccess ctxOut103.pos = pos104 + 1;
                    b104[pos104] = 102;
                case FEAT_TWO_PETS:
                    ctxOut104 = ctx.out;
                    if ((@:privateAccess ctxOut104.pos) == (@:privateAccess ctxOut104.size)) {
                        (@:privateAccess ctxOut104.__expand(0));
                    }
                    b105 = (@:privateAccess ctxOut104.b);
                    pos105 = (@:privateAccess ctxOut104.pos);
                    @:privateAccess ctxOut104.pos = pos105 + 1;
                    b105[pos105] = 103;
                case FEAT_STAPHY_KILL_STAPHY:
                    ctxOut105 = ctx.out;
                    if ((@:privateAccess ctxOut105.pos) == (@:privateAccess ctxOut105.size)) {
                        (@:privateAccess ctxOut105.__expand(0));
                    }
                    b106 = (@:privateAccess ctxOut105.b);
                    pos106 = (@:privateAccess ctxOut105.pos);
                    @:privateAccess ctxOut105.pos = pos106 + 1;
                    b106[pos106] = 104;
                case FIGHT_BEAT_AMAZONS:
                    ctxOut106 = ctx.out;
                    if ((@:privateAccess ctxOut106.pos) == (@:privateAccess ctxOut106.size)) {
                        (@:privateAccess ctxOut106.__expand(0));
                    }
                    b107 = (@:privateAccess ctxOut106.b);
                    pos107 = (@:privateAccess ctxOut106.pos);
                    @:privateAccess ctxOut106.pos = pos107 + 1;
                    b107[pos107] = 105;
                case FIGHT_BEAT_AMAZONS_NODAMAGE:
                    ctxOut107 = ctx.out;
                    if ((@:privateAccess ctxOut107.pos) == (@:privateAccess ctxOut107.size)) {
                        (@:privateAccess ctxOut107.__expand(0));
                    }
                    b108 = (@:privateAccess ctxOut107.b);
                    pos108 = (@:privateAccess ctxOut107.pos);
                    @:privateAccess ctxOut107.pos = pos108 + 1;
                    b108[pos108] = 106;
            }
        }
    }
}

class Achievements_EAchievement {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_achievements_EAchievement {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return Pkg_achievements_EAchievement.BIOME_REACHED_COURTYARD;
            case 2:
                return Pkg_achievements_EAchievement.BIOME_REACHED_PRISONROOF;
            case 3:
                return Pkg_achievements_EAchievement.BIOME_REACHED_BRIDGE;
            case 4:
                return Pkg_achievements_EAchievement.BIOME_REACHED_OSSUARY;
            case 5:
                return Pkg_achievements_EAchievement.BIOME_REACHED_PRISONDEPTH;
            case 6:
                return Pkg_achievements_EAchievement.BIOME_REACHED_SEWERS;
            case 7:
                return Pkg_achievements_EAchievement.BIOME_REACHED_SEWERSDEPTH;
            case 8:
                return Pkg_achievements_EAchievement.BIOME_REACHED_STILTVILLAGE;
            case 9:
                return Pkg_achievements_EAchievement.BIOME_REACHED_CEMETERY;
            case 10:
                return Pkg_achievements_EAchievement.BIOME_REACHED_CRYPT;
            case 11:
                return Pkg_achievements_EAchievement.BIOME_REACHED_CLOCKTOWER;
            case 12:
                return Pkg_achievements_EAchievement.BIOME_REACHED_TOPCLOCKTOWER;
            case 13:
                return Pkg_achievements_EAchievement.BIOME_REACHED_ANCIENTTEMPLE;
            case 14:
                return Pkg_achievements_EAchievement.BIOME_REACHED_CASTLE;
            case 15:
                return Pkg_achievements_EAchievement.BIOME_REACHED_THRONE;
            case 16:
                return Pkg_achievements_EAchievement.EXPLO_GETRUNE_VINE;
            case 17:
                return Pkg_achievements_EAchievement.EXPLO_GETRUNE_SCORING;
            case 18:
                return Pkg_achievements_EAchievement.EXPLO_GETRUNE_TELEPORT;
            case 19:
                return Pkg_achievements_EAchievement.EXPLO_GETRUNE_BREAKGROUND;
            case 20:
                return Pkg_achievements_EAchievement.EXPLO_GETRUNE_WALLGRAB;
            case 21:
                return Pkg_achievements_EAchievement.EXPLO_FIRST_TIMEDDOOR;
            case 22:
                return Pkg_achievements_EAchievement.EXPLO_FIRST_RIFTCHALLENGE;
            case 23:
                return Pkg_achievements_EAchievement.EXPLO_FIRST_SECRETZONE;
            case 24:
                return Pkg_achievements_EAchievement.FEAT_KILLWITH_ELEVATOR;
            case 25:
                return Pkg_achievements_EAchievement.FEAT_KILLYOURSELF_ELEVATOR;
            case 26:
                return Pkg_achievements_EAchievement.FEAT_KILLYOURSELF_NOPE;
            case 27:
                return Pkg_achievements_EAchievement.FEAT_DEATH_LOST_100_CELLS;
            case 28:
                return Pkg_achievements_EAchievement.FEAT_DIVE_SPIKES;
            case 29:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_STARTWEAPON;
            case 30:
                return Pkg_achievements_EAchievement.FEAT_SURVIVE_CURSE;
            case 31:
                return Pkg_achievements_EAchievement.FEAT_COMPLETE_1_DAILYRUN;
            case 32:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_100_ELITES;
            case 33:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_BEHEMOTH;
            case 34:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_BEHOLDER;
            case 35:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_BERSERK;
            case 36:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_KINGSHAND;
            case 37:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_BEHEMOTH_NODAMAGE;
            case 38:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE;
            case 39:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE;
            case 40:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_KINGSHAND_NODAMAGE;
            case 41:
                return Pkg_achievements_EAchievement.EQUIP_UNLOCK_10_WEAPONS;
            case 42:
                return Pkg_achievements_EAchievement.EQUIP_UNLOCK_10_ACTIVES;
            case 43:
                return Pkg_achievements_EAchievement.EQUIP_ENDGAME_YOLO;
            case 44:
                return Pkg_achievements_EAchievement.EQUIP_ENDGAME_CURSEDSWORD;
            case 45:
                return Pkg_achievements_EAchievement.EXPLO_GETBOSSRUNE_FIRST;
            case 46:
                return Pkg_achievements_EAchievement.EXPLO_GETBOSSRUNE_SECOND;
            case 47:
                return Pkg_achievements_EAchievement.EXPLO_GETBOSSRUNE_THIRD;
            case 48:
                return Pkg_achievements_EAchievement.EXPLO_GETBOSSRUNE_FOURTH;
            case 49:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_BOSSRUNE_1;
            case 50:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_BOSSRUNE_2;
            case 51:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_BOSSRUNE_3;
            case 52:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_BOSSRUNE_4;
            case 53:
                return Pkg_achievements_EAchievement.BIOME_REACHED_BEHOLDERPIT;
            case 54:
                return Pkg_achievements_EAchievement.EXPLO_GETBOSSRUNE_FIFTH;
            case 55:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_GIANT;
            case 56:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_COLLECTOR;
            case 57:
                return Pkg_achievements_EAchievement.BIOME_REACHED_CAVERN;
            case 58:
                return Pkg_achievements_EAchievement.BIOME_REACHED_ASTROLAB;
            case 59:
                return Pkg_achievements_EAchievement.BIOME_REACHED_GIANT;
            case 60:
                return Pkg_achievements_EAchievement.BIOME_REACHED_OBSERVATORY;
            case 61:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_BOSSRUNE_5;
            case 62:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_GIANT_NODAMAGE;
            case 63:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_COLLECTOR_NODAMAGE;
            case 64:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_MAMATICK;
            case 65:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE;
            case 66:
                return Pkg_achievements_EAchievement.FEAT_ENDGAME_NOKILL_MUSHROOM_BOI;
            case 67:
                return Pkg_achievements_EAchievement.FEAT_EXPLODE_MUSHROOM_BOI;
            case 68:
                return Pkg_achievements_EAchievement.FEAT_SACRIFICE_MUSHROOM_BOI;
            case 69:
                return Pkg_achievements_EAchievement.FEAT_PRISON_NOBREAK_DOOR;
            case 70:
                return Pkg_achievements_EAchievement.BIOME_REACHED_GREENHOUSE;
            case 71:
                return Pkg_achievements_EAchievement.BIOME_REACHED_SWAMP;
            case 72:
                return Pkg_achievements_EAchievement.BIOME_REACHED_SWAMPHEART;
            case 73:
                return Pkg_achievements_EAchievement.BIOME_REACHED_PRISONCORRUPT;
            case 74:
                return Pkg_achievements_EAchievement.BIOME_REACHED_DISTILLERY;
            case 75:
                return Pkg_achievements_EAchievement.FEAT_FINISHLEVEL_NOLAUNCHER;
            case 76:
                return Pkg_achievements_EAchievement.FEAT_KILLWITH_BARREL;
            case 77:
                return Pkg_achievements_EAchievement.BIOME_REACHED_GARDENER;
            case 78:
                return Pkg_achievements_EAchievement.BIOME_REACHED_CLIFF;
            case 79:
                return Pkg_achievements_EAchievement.BIOME_REACHED_TUMULUS;
            case 80:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_GARDENER_NOBOUNCE;
            case 81:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_GARDENER;
            case 82:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_GARDENER_NODAMAGE;
            case 83:
                return Pkg_achievements_EAchievement.FEAT_NECROMANT_REVIVE_3_MOBS;
            case 84:
                return Pkg_achievements_EAchievement.FEAT_FLYINGSWORD_JEALOUSY;
            case 85:
                return Pkg_achievements_EAchievement.FEAT_LIGHTNING_WATER_KILL;
            case 86:
                return Pkg_achievements_EAchievement.FEAT_COMBO_SICKLES;
            case 87:
                return Pkg_achievements_EAchievement.FEAT_PENDULO_TRAP_KILL;
            case 88:
                return Pkg_achievements_EAchievement.FEAT_COSTUME_REQUIRED;
            case 89:
                return Pkg_achievements_EAchievement.BIOME_REACHED_SHIPWRECK;
            case 90:
                return Pkg_achievements_EAchievement.BIOME_REACHED_LIGHTHOUSE;
            case 91:
                return Pkg_achievements_EAchievement.BIOME_REACHED_QUEENARENA;
            case 92:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_QUEEN;
            case 93:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_QUEEN_NODAMAGE;
            case 94:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_QUEEN_FALL;
            case 95:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_QUEEN_CARDS;
            case 96:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_QUEEN_COSTUME;
            case 97:
                return Pkg_achievements_EAchievement.FEAT_STAPHY_EVOLVE;
            case 98:
                return Pkg_achievements_EAchievement.FEAT_KILL_PIRATE_CANNON;
            case 99:
                return Pkg_achievements_EAchievement.FEAT_WRECKINGBALL_STRIKE;
            case 100:
                return Pkg_achievements_EAchievement.FEAT_HANDHOOK_SPIKES;
            case 101:
                return Pkg_achievements_EAchievement.FEAT_SHARK_WATER;
            case 102:
                return Pkg_achievements_EAchievement.FEAT_SERVANT_COSTUME;
            case 103:
                return Pkg_achievements_EAchievement.FEAT_TWO_PETS;
            case 104:
                return Pkg_achievements_EAchievement.FEAT_STAPHY_KILL_STAPHY;
            case 105:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_AMAZONS;
            case 106:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_AMAZONS_NODAMAGE;
            case 107:
                return Pkg_achievements_EAchievement.BIOME_REACHED_BANK;
            case 108:
                return Pkg_achievements_EAchievement.FEAT_DEBT;
            case 109:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_MIMIC;
            case 110:
                return Pkg_achievements_EAchievement.BIOME_REACHED_PGARDEN;
            case 111:
                return Pkg_achievements_EAchievement.BIOME_REACHED_PCASTLE;
            case 112:
                return Pkg_achievements_EAchievement.BIOME_REACHED_DEATH;
            case 113:
                return Pkg_achievements_EAchievement.BIOME_REACHED_DOOKU;
            case 114:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_DEATH;
            case 115:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_DEATH_NODAMAGE;
            case 116:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_DOOKU;
            case 117:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_DOOKU_BEAST;
            case 118:
                return Pkg_achievements_EAchievement.FIGHT_BEAT_DOOKU_NODAMAGE;
            case 119:
                return Pkg_achievements_EAchievement.FEAT_CAT_KILL_DEATH;
            case 120:
                return Pkg_achievements_EAchievement.FEAT_AXE_KILL_WWOLF;
            case 121:
                return Pkg_achievements_EAchievement.FEAT_VKILLER_KILL_DOOKU;
            case 122:
                return Pkg_achievements_EAchievement.FEAT_BIBLE_MULTI_HIT;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_achievements_EAchievement): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ctxOut28: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var ctxOut30: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var ctxOut36: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ctxOut38: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var ctxOut39: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var ctxOut40: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var ctxOut41: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var ctxOut42: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var ctxOut43: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var ctxOut44: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var ctxOut45: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var ctxOut46: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var ctxOut47: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var ctxOut48: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var ctxOut49: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var ctxOut50: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var ctxOut51: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos52: Int;
        var ctxOut52: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos53: Int;
        var ctxOut53: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos54: Int;
        var ctxOut54: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos55: Int;
        var ctxOut55: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos56: Int;
        var ctxOut56: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos57: Int;
        var ctxOut57: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos58: Int;
        var ctxOut58: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos59: Int;
        var ctxOut59: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos60: Int;
        var ctxOut60: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos61: Int;
        var ctxOut61: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos62: Int;
        var ctxOut62: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos63: Int;
        var ctxOut63: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos64: Int;
        var ctxOut64: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos65: Int;
        var ctxOut65: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos66: Int;
        var ctxOut66: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos67: Int;
        var ctxOut67: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos68: Int;
        var ctxOut68: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos69: Int;
        var ctxOut69: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos70: Int;
        var ctxOut70: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos71: Int;
        var ctxOut71: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos72: Int;
        var ctxOut72: haxe.io.BytesBuffer;
        var b73: hl.Bytes;
        var pos73: Int;
        var ctxOut73: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos74: Int;
        var ctxOut74: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos75: Int;
        var ctxOut75: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos76: Int;
        var ctxOut76: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos77: Int;
        var ctxOut77: haxe.io.BytesBuffer;
        var b78: hl.Bytes;
        var pos78: Int;
        var ctxOut78: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos79: Int;
        var ctxOut79: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos80: Int;
        var ctxOut80: haxe.io.BytesBuffer;
        var b81: hl.Bytes;
        var pos81: Int;
        var ctxOut81: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos82: Int;
        var ctxOut82: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos83: Int;
        var ctxOut83: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos84: Int;
        var ctxOut84: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos85: Int;
        var ctxOut85: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos86: Int;
        var ctxOut86: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos87: Int;
        var ctxOut87: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos88: Int;
        var ctxOut88: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos89: Int;
        var ctxOut89: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos90: Int;
        var ctxOut90: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos91: Int;
        var ctxOut91: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos92: Int;
        var ctxOut92: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos93: Int;
        var ctxOut93: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos94: Int;
        var ctxOut94: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos95: Int;
        var ctxOut95: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos96: Int;
        var ctxOut96: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos97: Int;
        var ctxOut97: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos98: Int;
        var ctxOut98: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos99: Int;
        var ctxOut99: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos100: Int;
        var ctxOut100: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos101: Int;
        var ctxOut101: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos102: Int;
        var ctxOut102: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos103: Int;
        var ctxOut103: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos104: Int;
        var ctxOut104: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos105: Int;
        var ctxOut105: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos106: Int;
        var ctxOut106: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos107: Int;
        var ctxOut107: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos108: Int;
        var ctxOut108: haxe.io.BytesBuffer;
        var b109: hl.Bytes;
        var pos109: Int;
        var ctxOut109: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos110: Int;
        var ctxOut110: haxe.io.BytesBuffer;
        var b111: hl.Bytes;
        var pos111: Int;
        var ctxOut111: haxe.io.BytesBuffer;
        var b112: hl.Bytes;
        var pos112: Int;
        var ctxOut112: haxe.io.BytesBuffer;
        var b113: hl.Bytes;
        var pos113: Int;
        var ctxOut113: haxe.io.BytesBuffer;
        var b114: hl.Bytes;
        var pos114: Int;
        var ctxOut114: haxe.io.BytesBuffer;
        var b115: hl.Bytes;
        var pos115: Int;
        var ctxOut115: haxe.io.BytesBuffer;
        var b116: hl.Bytes;
        var pos116: Int;
        var ctxOut116: haxe.io.BytesBuffer;
        var b117: hl.Bytes;
        var pos117: Int;
        var ctxOut117: haxe.io.BytesBuffer;
        var b118: hl.Bytes;
        var pos118: Int;
        var ctxOut118: haxe.io.BytesBuffer;
        var b119: hl.Bytes;
        var pos119: Int;
        var ctxOut119: haxe.io.BytesBuffer;
        var b120: hl.Bytes;
        var pos120: Int;
        var ctxOut120: haxe.io.BytesBuffer;
        var b121: hl.Bytes;
        var pos121: Int;
        var ctxOut121: haxe.io.BytesBuffer;
        var b122: hl.Bytes;
        var pos122: Int;
        var ctxOut122: haxe.io.BytesBuffer;
        var b123: hl.Bytes;
        var pos123: Int;
        var ctxOut123: haxe.io.BytesBuffer;
        var b124: hl.Bytes;
        var pos124: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case BIOME_REACHED_COURTYARD:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case BIOME_REACHED_PRISONROOF:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case BIOME_REACHED_BRIDGE:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case BIOME_REACHED_OSSUARY:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case BIOME_REACHED_PRISONDEPTH:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case BIOME_REACHED_SEWERS:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case BIOME_REACHED_SEWERSDEPTH:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case BIOME_REACHED_STILTVILLAGE:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case BIOME_REACHED_CEMETERY:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case BIOME_REACHED_CRYPT:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case BIOME_REACHED_CLOCKTOWER:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
                case BIOME_REACHED_TOPCLOCKTOWER:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut13.b);
                    pos14 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos14 + 1;
                    b14[pos14] = 12;
                case BIOME_REACHED_ANCIENTTEMPLE:
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut14.b);
                    pos15 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos15 + 1;
                    b15[pos15] = 13;
                case BIOME_REACHED_CASTLE:
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut15.b);
                    pos16 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos16 + 1;
                    b16[pos16] = 14;
                case BIOME_REACHED_THRONE:
                    ctxOut16 = ctx.out;
                    if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                        (@:privateAccess ctxOut16.__expand(0));
                    }
                    b17 = (@:privateAccess ctxOut16.b);
                    pos17 = (@:privateAccess ctxOut16.pos);
                    @:privateAccess ctxOut16.pos = pos17 + 1;
                    b17[pos17] = 15;
                case EXPLO_GETRUNE_VINE:
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b18 = (@:privateAccess ctxOut17.b);
                    pos18 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos18 + 1;
                    b18[pos18] = 16;
                case EXPLO_GETRUNE_SCORING:
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b19 = (@:privateAccess ctxOut18.b);
                    pos19 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos19 + 1;
                    b19[pos19] = 17;
                case EXPLO_GETRUNE_TELEPORT:
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b20 = (@:privateAccess ctxOut19.b);
                    pos20 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos20 + 1;
                    b20[pos20] = 18;
                case EXPLO_GETRUNE_BREAKGROUND:
                    ctxOut20 = ctx.out;
                    if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                        (@:privateAccess ctxOut20.__expand(0));
                    }
                    b21 = (@:privateAccess ctxOut20.b);
                    pos21 = (@:privateAccess ctxOut20.pos);
                    @:privateAccess ctxOut20.pos = pos21 + 1;
                    b21[pos21] = 19;
                case EXPLO_GETRUNE_WALLGRAB:
                    ctxOut21 = ctx.out;
                    if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                        (@:privateAccess ctxOut21.__expand(0));
                    }
                    b22 = (@:privateAccess ctxOut21.b);
                    pos22 = (@:privateAccess ctxOut21.pos);
                    @:privateAccess ctxOut21.pos = pos22 + 1;
                    b22[pos22] = 20;
                case EXPLO_FIRST_TIMEDDOOR:
                    ctxOut22 = ctx.out;
                    if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                        (@:privateAccess ctxOut22.__expand(0));
                    }
                    b23 = (@:privateAccess ctxOut22.b);
                    pos23 = (@:privateAccess ctxOut22.pos);
                    @:privateAccess ctxOut22.pos = pos23 + 1;
                    b23[pos23] = 21;
                case EXPLO_FIRST_RIFTCHALLENGE:
                    ctxOut23 = ctx.out;
                    if ((@:privateAccess ctxOut23.pos) == (@:privateAccess ctxOut23.size)) {
                        (@:privateAccess ctxOut23.__expand(0));
                    }
                    b24 = (@:privateAccess ctxOut23.b);
                    pos24 = (@:privateAccess ctxOut23.pos);
                    @:privateAccess ctxOut23.pos = pos24 + 1;
                    b24[pos24] = 22;
                case EXPLO_FIRST_SECRETZONE:
                    ctxOut24 = ctx.out;
                    if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                        (@:privateAccess ctxOut24.__expand(0));
                    }
                    b25 = (@:privateAccess ctxOut24.b);
                    pos25 = (@:privateAccess ctxOut24.pos);
                    @:privateAccess ctxOut24.pos = pos25 + 1;
                    b25[pos25] = 23;
                case FEAT_KILLWITH_ELEVATOR:
                    ctxOut25 = ctx.out;
                    if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                        (@:privateAccess ctxOut25.__expand(0));
                    }
                    b26 = (@:privateAccess ctxOut25.b);
                    pos26 = (@:privateAccess ctxOut25.pos);
                    @:privateAccess ctxOut25.pos = pos26 + 1;
                    b26[pos26] = 24;
                case FEAT_KILLYOURSELF_ELEVATOR:
                    ctxOut26 = ctx.out;
                    if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                        (@:privateAccess ctxOut26.__expand(0));
                    }
                    b27 = (@:privateAccess ctxOut26.b);
                    pos27 = (@:privateAccess ctxOut26.pos);
                    @:privateAccess ctxOut26.pos = pos27 + 1;
                    b27[pos27] = 25;
                case FEAT_KILLYOURSELF_NOPE:
                    ctxOut27 = ctx.out;
                    if ((@:privateAccess ctxOut27.pos) == (@:privateAccess ctxOut27.size)) {
                        (@:privateAccess ctxOut27.__expand(0));
                    }
                    b28 = (@:privateAccess ctxOut27.b);
                    pos28 = (@:privateAccess ctxOut27.pos);
                    @:privateAccess ctxOut27.pos = pos28 + 1;
                    b28[pos28] = 26;
                case FEAT_DEATH_LOST_100_CELLS:
                    ctxOut28 = ctx.out;
                    if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                        (@:privateAccess ctxOut28.__expand(0));
                    }
                    b29 = (@:privateAccess ctxOut28.b);
                    pos29 = (@:privateAccess ctxOut28.pos);
                    @:privateAccess ctxOut28.pos = pos29 + 1;
                    b29[pos29] = 27;
                case FEAT_DIVE_SPIKES:
                    ctxOut29 = ctx.out;
                    if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                        (@:privateAccess ctxOut29.__expand(0));
                    }
                    b30 = (@:privateAccess ctxOut29.b);
                    pos30 = (@:privateAccess ctxOut29.pos);
                    @:privateAccess ctxOut29.pos = pos30 + 1;
                    b30[pos30] = 28;
                case FEAT_ENDGAME_STARTWEAPON:
                    ctxOut30 = ctx.out;
                    if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                        (@:privateAccess ctxOut30.__expand(0));
                    }
                    b31 = (@:privateAccess ctxOut30.b);
                    pos31 = (@:privateAccess ctxOut30.pos);
                    @:privateAccess ctxOut30.pos = pos31 + 1;
                    b31[pos31] = 29;
                case FEAT_SURVIVE_CURSE:
                    ctxOut31 = ctx.out;
                    if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                        (@:privateAccess ctxOut31.__expand(0));
                    }
                    b32 = (@:privateAccess ctxOut31.b);
                    pos32 = (@:privateAccess ctxOut31.pos);
                    @:privateAccess ctxOut31.pos = pos32 + 1;
                    b32[pos32] = 30;
                case FEAT_COMPLETE_1_DAILYRUN:
                    ctxOut32 = ctx.out;
                    if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                        (@:privateAccess ctxOut32.__expand(0));
                    }
                    b33 = (@:privateAccess ctxOut32.b);
                    pos33 = (@:privateAccess ctxOut32.pos);
                    @:privateAccess ctxOut32.pos = pos33 + 1;
                    b33[pos33] = 31;
                case FIGHT_BEAT_100_ELITES:
                    ctxOut33 = ctx.out;
                    if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                        (@:privateAccess ctxOut33.__expand(0));
                    }
                    b34 = (@:privateAccess ctxOut33.b);
                    pos34 = (@:privateAccess ctxOut33.pos);
                    @:privateAccess ctxOut33.pos = pos34 + 1;
                    b34[pos34] = 32;
                case FIGHT_BEAT_BEHEMOTH:
                    ctxOut34 = ctx.out;
                    if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                        (@:privateAccess ctxOut34.__expand(0));
                    }
                    b35 = (@:privateAccess ctxOut34.b);
                    pos35 = (@:privateAccess ctxOut34.pos);
                    @:privateAccess ctxOut34.pos = pos35 + 1;
                    b35[pos35] = 33;
                case FIGHT_BEAT_BEHOLDER:
                    ctxOut35 = ctx.out;
                    if ((@:privateAccess ctxOut35.pos) == (@:privateAccess ctxOut35.size)) {
                        (@:privateAccess ctxOut35.__expand(0));
                    }
                    b36 = (@:privateAccess ctxOut35.b);
                    pos36 = (@:privateAccess ctxOut35.pos);
                    @:privateAccess ctxOut35.pos = pos36 + 1;
                    b36[pos36] = 34;
                case FIGHT_BEAT_BERSERK:
                    ctxOut36 = ctx.out;
                    if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                        (@:privateAccess ctxOut36.__expand(0));
                    }
                    b37 = (@:privateAccess ctxOut36.b);
                    pos37 = (@:privateAccess ctxOut36.pos);
                    @:privateAccess ctxOut36.pos = pos37 + 1;
                    b37[pos37] = 35;
                case FIGHT_BEAT_KINGSHAND:
                    ctxOut37 = ctx.out;
                    if ((@:privateAccess ctxOut37.pos) == (@:privateAccess ctxOut37.size)) {
                        (@:privateAccess ctxOut37.__expand(0));
                    }
                    b38 = (@:privateAccess ctxOut37.b);
                    pos38 = (@:privateAccess ctxOut37.pos);
                    @:privateAccess ctxOut37.pos = pos38 + 1;
                    b38[pos38] = 36;
                case FIGHT_BEAT_BEHEMOTH_NODAMAGE:
                    ctxOut38 = ctx.out;
                    if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                        (@:privateAccess ctxOut38.__expand(0));
                    }
                    b39 = (@:privateAccess ctxOut38.b);
                    pos39 = (@:privateAccess ctxOut38.pos);
                    @:privateAccess ctxOut38.pos = pos39 + 1;
                    b39[pos39] = 37;
                case FIGHT_BEAT_BEHOLDER_NODAMAGE:
                    ctxOut39 = ctx.out;
                    if ((@:privateAccess ctxOut39.pos) == (@:privateAccess ctxOut39.size)) {
                        (@:privateAccess ctxOut39.__expand(0));
                    }
                    b40 = (@:privateAccess ctxOut39.b);
                    pos40 = (@:privateAccess ctxOut39.pos);
                    @:privateAccess ctxOut39.pos = pos40 + 1;
                    b40[pos40] = 38;
                case FIGHT_BEAT_BERSERK_NODAMAGE:
                    ctxOut40 = ctx.out;
                    if ((@:privateAccess ctxOut40.pos) == (@:privateAccess ctxOut40.size)) {
                        (@:privateAccess ctxOut40.__expand(0));
                    }
                    b41 = (@:privateAccess ctxOut40.b);
                    pos41 = (@:privateAccess ctxOut40.pos);
                    @:privateAccess ctxOut40.pos = pos41 + 1;
                    b41[pos41] = 39;
                case FIGHT_BEAT_KINGSHAND_NODAMAGE:
                    ctxOut41 = ctx.out;
                    if ((@:privateAccess ctxOut41.pos) == (@:privateAccess ctxOut41.size)) {
                        (@:privateAccess ctxOut41.__expand(0));
                    }
                    b42 = (@:privateAccess ctxOut41.b);
                    pos42 = (@:privateAccess ctxOut41.pos);
                    @:privateAccess ctxOut41.pos = pos42 + 1;
                    b42[pos42] = 40;
                case EQUIP_UNLOCK_10_WEAPONS:
                    ctxOut42 = ctx.out;
                    if ((@:privateAccess ctxOut42.pos) == (@:privateAccess ctxOut42.size)) {
                        (@:privateAccess ctxOut42.__expand(0));
                    }
                    b43 = (@:privateAccess ctxOut42.b);
                    pos43 = (@:privateAccess ctxOut42.pos);
                    @:privateAccess ctxOut42.pos = pos43 + 1;
                    b43[pos43] = 41;
                case EQUIP_UNLOCK_10_ACTIVES:
                    ctxOut43 = ctx.out;
                    if ((@:privateAccess ctxOut43.pos) == (@:privateAccess ctxOut43.size)) {
                        (@:privateAccess ctxOut43.__expand(0));
                    }
                    b44 = (@:privateAccess ctxOut43.b);
                    pos44 = (@:privateAccess ctxOut43.pos);
                    @:privateAccess ctxOut43.pos = pos44 + 1;
                    b44[pos44] = 42;
                case EQUIP_ENDGAME_YOLO:
                    ctxOut44 = ctx.out;
                    if ((@:privateAccess ctxOut44.pos) == (@:privateAccess ctxOut44.size)) {
                        (@:privateAccess ctxOut44.__expand(0));
                    }
                    b45 = (@:privateAccess ctxOut44.b);
                    pos45 = (@:privateAccess ctxOut44.pos);
                    @:privateAccess ctxOut44.pos = pos45 + 1;
                    b45[pos45] = 43;
                case EQUIP_ENDGAME_CURSEDSWORD:
                    ctxOut45 = ctx.out;
                    if ((@:privateAccess ctxOut45.pos) == (@:privateAccess ctxOut45.size)) {
                        (@:privateAccess ctxOut45.__expand(0));
                    }
                    b46 = (@:privateAccess ctxOut45.b);
                    pos46 = (@:privateAccess ctxOut45.pos);
                    @:privateAccess ctxOut45.pos = pos46 + 1;
                    b46[pos46] = 44;
                case EXPLO_GETBOSSRUNE_FIRST:
                    ctxOut46 = ctx.out;
                    if ((@:privateAccess ctxOut46.pos) == (@:privateAccess ctxOut46.size)) {
                        (@:privateAccess ctxOut46.__expand(0));
                    }
                    b47 = (@:privateAccess ctxOut46.b);
                    pos47 = (@:privateAccess ctxOut46.pos);
                    @:privateAccess ctxOut46.pos = pos47 + 1;
                    b47[pos47] = 45;
                case EXPLO_GETBOSSRUNE_SECOND:
                    ctxOut47 = ctx.out;
                    if ((@:privateAccess ctxOut47.pos) == (@:privateAccess ctxOut47.size)) {
                        (@:privateAccess ctxOut47.__expand(0));
                    }
                    b48 = (@:privateAccess ctxOut47.b);
                    pos48 = (@:privateAccess ctxOut47.pos);
                    @:privateAccess ctxOut47.pos = pos48 + 1;
                    b48[pos48] = 46;
                case EXPLO_GETBOSSRUNE_THIRD:
                    ctxOut48 = ctx.out;
                    if ((@:privateAccess ctxOut48.pos) == (@:privateAccess ctxOut48.size)) {
                        (@:privateAccess ctxOut48.__expand(0));
                    }
                    b49 = (@:privateAccess ctxOut48.b);
                    pos49 = (@:privateAccess ctxOut48.pos);
                    @:privateAccess ctxOut48.pos = pos49 + 1;
                    b49[pos49] = 47;
                case EXPLO_GETBOSSRUNE_FOURTH:
                    ctxOut49 = ctx.out;
                    if ((@:privateAccess ctxOut49.pos) == (@:privateAccess ctxOut49.size)) {
                        (@:privateAccess ctxOut49.__expand(0));
                    }
                    b50 = (@:privateAccess ctxOut49.b);
                    pos50 = (@:privateAccess ctxOut49.pos);
                    @:privateAccess ctxOut49.pos = pos50 + 1;
                    b50[pos50] = 48;
                case FEAT_ENDGAME_BOSSRUNE_1:
                    ctxOut50 = ctx.out;
                    if ((@:privateAccess ctxOut50.pos) == (@:privateAccess ctxOut50.size)) {
                        (@:privateAccess ctxOut50.__expand(0));
                    }
                    b51 = (@:privateAccess ctxOut50.b);
                    pos51 = (@:privateAccess ctxOut50.pos);
                    @:privateAccess ctxOut50.pos = pos51 + 1;
                    b51[pos51] = 49;
                case FEAT_ENDGAME_BOSSRUNE_2:
                    ctxOut51 = ctx.out;
                    if ((@:privateAccess ctxOut51.pos) == (@:privateAccess ctxOut51.size)) {
                        (@:privateAccess ctxOut51.__expand(0));
                    }
                    b52 = (@:privateAccess ctxOut51.b);
                    pos52 = (@:privateAccess ctxOut51.pos);
                    @:privateAccess ctxOut51.pos = pos52 + 1;
                    b52[pos52] = 50;
                case FEAT_ENDGAME_BOSSRUNE_3:
                    ctxOut52 = ctx.out;
                    if ((@:privateAccess ctxOut52.pos) == (@:privateAccess ctxOut52.size)) {
                        (@:privateAccess ctxOut52.__expand(0));
                    }
                    b53 = (@:privateAccess ctxOut52.b);
                    pos53 = (@:privateAccess ctxOut52.pos);
                    @:privateAccess ctxOut52.pos = pos53 + 1;
                    b53[pos53] = 51;
                case FEAT_ENDGAME_BOSSRUNE_4:
                    ctxOut53 = ctx.out;
                    if ((@:privateAccess ctxOut53.pos) == (@:privateAccess ctxOut53.size)) {
                        (@:privateAccess ctxOut53.__expand(0));
                    }
                    b54 = (@:privateAccess ctxOut53.b);
                    pos54 = (@:privateAccess ctxOut53.pos);
                    @:privateAccess ctxOut53.pos = pos54 + 1;
                    b54[pos54] = 52;
                case BIOME_REACHED_BEHOLDERPIT:
                    ctxOut54 = ctx.out;
                    if ((@:privateAccess ctxOut54.pos) == (@:privateAccess ctxOut54.size)) {
                        (@:privateAccess ctxOut54.__expand(0));
                    }
                    b55 = (@:privateAccess ctxOut54.b);
                    pos55 = (@:privateAccess ctxOut54.pos);
                    @:privateAccess ctxOut54.pos = pos55 + 1;
                    b55[pos55] = 53;
                case EXPLO_GETBOSSRUNE_FIFTH:
                    ctxOut55 = ctx.out;
                    if ((@:privateAccess ctxOut55.pos) == (@:privateAccess ctxOut55.size)) {
                        (@:privateAccess ctxOut55.__expand(0));
                    }
                    b56 = (@:privateAccess ctxOut55.b);
                    pos56 = (@:privateAccess ctxOut55.pos);
                    @:privateAccess ctxOut55.pos = pos56 + 1;
                    b56[pos56] = 54;
                case FIGHT_BEAT_GIANT:
                    ctxOut56 = ctx.out;
                    if ((@:privateAccess ctxOut56.pos) == (@:privateAccess ctxOut56.size)) {
                        (@:privateAccess ctxOut56.__expand(0));
                    }
                    b57 = (@:privateAccess ctxOut56.b);
                    pos57 = (@:privateAccess ctxOut56.pos);
                    @:privateAccess ctxOut56.pos = pos57 + 1;
                    b57[pos57] = 55;
                case FIGHT_BEAT_COLLECTOR:
                    ctxOut57 = ctx.out;
                    if ((@:privateAccess ctxOut57.pos) == (@:privateAccess ctxOut57.size)) {
                        (@:privateAccess ctxOut57.__expand(0));
                    }
                    b58 = (@:privateAccess ctxOut57.b);
                    pos58 = (@:privateAccess ctxOut57.pos);
                    @:privateAccess ctxOut57.pos = pos58 + 1;
                    b58[pos58] = 56;
                case BIOME_REACHED_CAVERN:
                    ctxOut58 = ctx.out;
                    if ((@:privateAccess ctxOut58.pos) == (@:privateAccess ctxOut58.size)) {
                        (@:privateAccess ctxOut58.__expand(0));
                    }
                    b59 = (@:privateAccess ctxOut58.b);
                    pos59 = (@:privateAccess ctxOut58.pos);
                    @:privateAccess ctxOut58.pos = pos59 + 1;
                    b59[pos59] = 57;
                case BIOME_REACHED_ASTROLAB:
                    ctxOut59 = ctx.out;
                    if ((@:privateAccess ctxOut59.pos) == (@:privateAccess ctxOut59.size)) {
                        (@:privateAccess ctxOut59.__expand(0));
                    }
                    b60 = (@:privateAccess ctxOut59.b);
                    pos60 = (@:privateAccess ctxOut59.pos);
                    @:privateAccess ctxOut59.pos = pos60 + 1;
                    b60[pos60] = 58;
                case BIOME_REACHED_GIANT:
                    ctxOut60 = ctx.out;
                    if ((@:privateAccess ctxOut60.pos) == (@:privateAccess ctxOut60.size)) {
                        (@:privateAccess ctxOut60.__expand(0));
                    }
                    b61 = (@:privateAccess ctxOut60.b);
                    pos61 = (@:privateAccess ctxOut60.pos);
                    @:privateAccess ctxOut60.pos = pos61 + 1;
                    b61[pos61] = 59;
                case BIOME_REACHED_OBSERVATORY:
                    ctxOut61 = ctx.out;
                    if ((@:privateAccess ctxOut61.pos) == (@:privateAccess ctxOut61.size)) {
                        (@:privateAccess ctxOut61.__expand(0));
                    }
                    b62 = (@:privateAccess ctxOut61.b);
                    pos62 = (@:privateAccess ctxOut61.pos);
                    @:privateAccess ctxOut61.pos = pos62 + 1;
                    b62[pos62] = 60;
                case FEAT_ENDGAME_BOSSRUNE_5:
                    ctxOut62 = ctx.out;
                    if ((@:privateAccess ctxOut62.pos) == (@:privateAccess ctxOut62.size)) {
                        (@:privateAccess ctxOut62.__expand(0));
                    }
                    b63 = (@:privateAccess ctxOut62.b);
                    pos63 = (@:privateAccess ctxOut62.pos);
                    @:privateAccess ctxOut62.pos = pos63 + 1;
                    b63[pos63] = 61;
                case FIGHT_BEAT_GIANT_NODAMAGE:
                    ctxOut63 = ctx.out;
                    if ((@:privateAccess ctxOut63.pos) == (@:privateAccess ctxOut63.size)) {
                        (@:privateAccess ctxOut63.__expand(0));
                    }
                    b64 = (@:privateAccess ctxOut63.b);
                    pos64 = (@:privateAccess ctxOut63.pos);
                    @:privateAccess ctxOut63.pos = pos64 + 1;
                    b64[pos64] = 62;
                case FIGHT_BEAT_COLLECTOR_NODAMAGE:
                    ctxOut64 = ctx.out;
                    if ((@:privateAccess ctxOut64.pos) == (@:privateAccess ctxOut64.size)) {
                        (@:privateAccess ctxOut64.__expand(0));
                    }
                    b65 = (@:privateAccess ctxOut64.b);
                    pos65 = (@:privateAccess ctxOut64.pos);
                    @:privateAccess ctxOut64.pos = pos65 + 1;
                    b65[pos65] = 63;
                case FIGHT_BEAT_MAMATICK:
                    ctxOut65 = ctx.out;
                    if ((@:privateAccess ctxOut65.pos) == (@:privateAccess ctxOut65.size)) {
                        (@:privateAccess ctxOut65.__expand(0));
                    }
                    b66 = (@:privateAccess ctxOut65.b);
                    pos66 = (@:privateAccess ctxOut65.pos);
                    @:privateAccess ctxOut65.pos = pos66 + 1;
                    b66[pos66] = 64;
                case FIGHT_BEAT_MAMATICK_NODAMAGE:
                    ctxOut66 = ctx.out;
                    if ((@:privateAccess ctxOut66.pos) == (@:privateAccess ctxOut66.size)) {
                        (@:privateAccess ctxOut66.__expand(0));
                    }
                    b67 = (@:privateAccess ctxOut66.b);
                    pos67 = (@:privateAccess ctxOut66.pos);
                    @:privateAccess ctxOut66.pos = pos67 + 1;
                    b67[pos67] = 65;
                case FEAT_ENDGAME_NOKILL_MUSHROOM_BOI:
                    ctxOut67 = ctx.out;
                    if ((@:privateAccess ctxOut67.pos) == (@:privateAccess ctxOut67.size)) {
                        (@:privateAccess ctxOut67.__expand(0));
                    }
                    b68 = (@:privateAccess ctxOut67.b);
                    pos68 = (@:privateAccess ctxOut67.pos);
                    @:privateAccess ctxOut67.pos = pos68 + 1;
                    b68[pos68] = 66;
                case FEAT_EXPLODE_MUSHROOM_BOI:
                    ctxOut68 = ctx.out;
                    if ((@:privateAccess ctxOut68.pos) == (@:privateAccess ctxOut68.size)) {
                        (@:privateAccess ctxOut68.__expand(0));
                    }
                    b69 = (@:privateAccess ctxOut68.b);
                    pos69 = (@:privateAccess ctxOut68.pos);
                    @:privateAccess ctxOut68.pos = pos69 + 1;
                    b69[pos69] = 67;
                case FEAT_SACRIFICE_MUSHROOM_BOI:
                    ctxOut69 = ctx.out;
                    if ((@:privateAccess ctxOut69.pos) == (@:privateAccess ctxOut69.size)) {
                        (@:privateAccess ctxOut69.__expand(0));
                    }
                    b70 = (@:privateAccess ctxOut69.b);
                    pos70 = (@:privateAccess ctxOut69.pos);
                    @:privateAccess ctxOut69.pos = pos70 + 1;
                    b70[pos70] = 68;
                case FEAT_PRISON_NOBREAK_DOOR:
                    ctxOut70 = ctx.out;
                    if ((@:privateAccess ctxOut70.pos) == (@:privateAccess ctxOut70.size)) {
                        (@:privateAccess ctxOut70.__expand(0));
                    }
                    b71 = (@:privateAccess ctxOut70.b);
                    pos71 = (@:privateAccess ctxOut70.pos);
                    @:privateAccess ctxOut70.pos = pos71 + 1;
                    b71[pos71] = 69;
                case BIOME_REACHED_GREENHOUSE:
                    ctxOut71 = ctx.out;
                    if ((@:privateAccess ctxOut71.pos) == (@:privateAccess ctxOut71.size)) {
                        (@:privateAccess ctxOut71.__expand(0));
                    }
                    b72 = (@:privateAccess ctxOut71.b);
                    pos72 = (@:privateAccess ctxOut71.pos);
                    @:privateAccess ctxOut71.pos = pos72 + 1;
                    b72[pos72] = 70;
                case BIOME_REACHED_SWAMP:
                    ctxOut72 = ctx.out;
                    if ((@:privateAccess ctxOut72.pos) == (@:privateAccess ctxOut72.size)) {
                        (@:privateAccess ctxOut72.__expand(0));
                    }
                    b73 = (@:privateAccess ctxOut72.b);
                    pos73 = (@:privateAccess ctxOut72.pos);
                    @:privateAccess ctxOut72.pos = pos73 + 1;
                    b73[pos73] = 71;
                case BIOME_REACHED_SWAMPHEART:
                    ctxOut73 = ctx.out;
                    if ((@:privateAccess ctxOut73.pos) == (@:privateAccess ctxOut73.size)) {
                        (@:privateAccess ctxOut73.__expand(0));
                    }
                    b74 = (@:privateAccess ctxOut73.b);
                    pos74 = (@:privateAccess ctxOut73.pos);
                    @:privateAccess ctxOut73.pos = pos74 + 1;
                    b74[pos74] = 72;
                case BIOME_REACHED_PRISONCORRUPT:
                    ctxOut74 = ctx.out;
                    if ((@:privateAccess ctxOut74.pos) == (@:privateAccess ctxOut74.size)) {
                        (@:privateAccess ctxOut74.__expand(0));
                    }
                    b75 = (@:privateAccess ctxOut74.b);
                    pos75 = (@:privateAccess ctxOut74.pos);
                    @:privateAccess ctxOut74.pos = pos75 + 1;
                    b75[pos75] = 73;
                case BIOME_REACHED_DISTILLERY:
                    ctxOut75 = ctx.out;
                    if ((@:privateAccess ctxOut75.pos) == (@:privateAccess ctxOut75.size)) {
                        (@:privateAccess ctxOut75.__expand(0));
                    }
                    b76 = (@:privateAccess ctxOut75.b);
                    pos76 = (@:privateAccess ctxOut75.pos);
                    @:privateAccess ctxOut75.pos = pos76 + 1;
                    b76[pos76] = 74;
                case FEAT_FINISHLEVEL_NOLAUNCHER:
                    ctxOut76 = ctx.out;
                    if ((@:privateAccess ctxOut76.pos) == (@:privateAccess ctxOut76.size)) {
                        (@:privateAccess ctxOut76.__expand(0));
                    }
                    b77 = (@:privateAccess ctxOut76.b);
                    pos77 = (@:privateAccess ctxOut76.pos);
                    @:privateAccess ctxOut76.pos = pos77 + 1;
                    b77[pos77] = 75;
                case FEAT_KILLWITH_BARREL:
                    ctxOut77 = ctx.out;
                    if ((@:privateAccess ctxOut77.pos) == (@:privateAccess ctxOut77.size)) {
                        (@:privateAccess ctxOut77.__expand(0));
                    }
                    b78 = (@:privateAccess ctxOut77.b);
                    pos78 = (@:privateAccess ctxOut77.pos);
                    @:privateAccess ctxOut77.pos = pos78 + 1;
                    b78[pos78] = 76;
                case BIOME_REACHED_GARDENER:
                    ctxOut78 = ctx.out;
                    if ((@:privateAccess ctxOut78.pos) == (@:privateAccess ctxOut78.size)) {
                        (@:privateAccess ctxOut78.__expand(0));
                    }
                    b79 = (@:privateAccess ctxOut78.b);
                    pos79 = (@:privateAccess ctxOut78.pos);
                    @:privateAccess ctxOut78.pos = pos79 + 1;
                    b79[pos79] = 77;
                case BIOME_REACHED_CLIFF:
                    ctxOut79 = ctx.out;
                    if ((@:privateAccess ctxOut79.pos) == (@:privateAccess ctxOut79.size)) {
                        (@:privateAccess ctxOut79.__expand(0));
                    }
                    b80 = (@:privateAccess ctxOut79.b);
                    pos80 = (@:privateAccess ctxOut79.pos);
                    @:privateAccess ctxOut79.pos = pos80 + 1;
                    b80[pos80] = 78;
                case BIOME_REACHED_TUMULUS:
                    ctxOut80 = ctx.out;
                    if ((@:privateAccess ctxOut80.pos) == (@:privateAccess ctxOut80.size)) {
                        (@:privateAccess ctxOut80.__expand(0));
                    }
                    b81 = (@:privateAccess ctxOut80.b);
                    pos81 = (@:privateAccess ctxOut80.pos);
                    @:privateAccess ctxOut80.pos = pos81 + 1;
                    b81[pos81] = 79;
                case FIGHT_BEAT_GARDENER_NOBOUNCE:
                    ctxOut81 = ctx.out;
                    if ((@:privateAccess ctxOut81.pos) == (@:privateAccess ctxOut81.size)) {
                        (@:privateAccess ctxOut81.__expand(0));
                    }
                    b82 = (@:privateAccess ctxOut81.b);
                    pos82 = (@:privateAccess ctxOut81.pos);
                    @:privateAccess ctxOut81.pos = pos82 + 1;
                    b82[pos82] = 80;
                case FIGHT_BEAT_GARDENER:
                    ctxOut82 = ctx.out;
                    if ((@:privateAccess ctxOut82.pos) == (@:privateAccess ctxOut82.size)) {
                        (@:privateAccess ctxOut82.__expand(0));
                    }
                    b83 = (@:privateAccess ctxOut82.b);
                    pos83 = (@:privateAccess ctxOut82.pos);
                    @:privateAccess ctxOut82.pos = pos83 + 1;
                    b83[pos83] = 81;
                case FIGHT_BEAT_GARDENER_NODAMAGE:
                    ctxOut83 = ctx.out;
                    if ((@:privateAccess ctxOut83.pos) == (@:privateAccess ctxOut83.size)) {
                        (@:privateAccess ctxOut83.__expand(0));
                    }
                    b84 = (@:privateAccess ctxOut83.b);
                    pos84 = (@:privateAccess ctxOut83.pos);
                    @:privateAccess ctxOut83.pos = pos84 + 1;
                    b84[pos84] = 82;
                case FEAT_NECROMANT_REVIVE_3_MOBS:
                    ctxOut84 = ctx.out;
                    if ((@:privateAccess ctxOut84.pos) == (@:privateAccess ctxOut84.size)) {
                        (@:privateAccess ctxOut84.__expand(0));
                    }
                    b85 = (@:privateAccess ctxOut84.b);
                    pos85 = (@:privateAccess ctxOut84.pos);
                    @:privateAccess ctxOut84.pos = pos85 + 1;
                    b85[pos85] = 83;
                case FEAT_FLYINGSWORD_JEALOUSY:
                    ctxOut85 = ctx.out;
                    if ((@:privateAccess ctxOut85.pos) == (@:privateAccess ctxOut85.size)) {
                        (@:privateAccess ctxOut85.__expand(0));
                    }
                    b86 = (@:privateAccess ctxOut85.b);
                    pos86 = (@:privateAccess ctxOut85.pos);
                    @:privateAccess ctxOut85.pos = pos86 + 1;
                    b86[pos86] = 84;
                case FEAT_LIGHTNING_WATER_KILL:
                    ctxOut86 = ctx.out;
                    if ((@:privateAccess ctxOut86.pos) == (@:privateAccess ctxOut86.size)) {
                        (@:privateAccess ctxOut86.__expand(0));
                    }
                    b87 = (@:privateAccess ctxOut86.b);
                    pos87 = (@:privateAccess ctxOut86.pos);
                    @:privateAccess ctxOut86.pos = pos87 + 1;
                    b87[pos87] = 85;
                case FEAT_COMBO_SICKLES:
                    ctxOut87 = ctx.out;
                    if ((@:privateAccess ctxOut87.pos) == (@:privateAccess ctxOut87.size)) {
                        (@:privateAccess ctxOut87.__expand(0));
                    }
                    b88 = (@:privateAccess ctxOut87.b);
                    pos88 = (@:privateAccess ctxOut87.pos);
                    @:privateAccess ctxOut87.pos = pos88 + 1;
                    b88[pos88] = 86;
                case FEAT_PENDULO_TRAP_KILL:
                    ctxOut88 = ctx.out;
                    if ((@:privateAccess ctxOut88.pos) == (@:privateAccess ctxOut88.size)) {
                        (@:privateAccess ctxOut88.__expand(0));
                    }
                    b89 = (@:privateAccess ctxOut88.b);
                    pos89 = (@:privateAccess ctxOut88.pos);
                    @:privateAccess ctxOut88.pos = pos89 + 1;
                    b89[pos89] = 87;
                case FEAT_COSTUME_REQUIRED:
                    ctxOut89 = ctx.out;
                    if ((@:privateAccess ctxOut89.pos) == (@:privateAccess ctxOut89.size)) {
                        (@:privateAccess ctxOut89.__expand(0));
                    }
                    b90 = (@:privateAccess ctxOut89.b);
                    pos90 = (@:privateAccess ctxOut89.pos);
                    @:privateAccess ctxOut89.pos = pos90 + 1;
                    b90[pos90] = 88;
                case BIOME_REACHED_SHIPWRECK:
                    ctxOut90 = ctx.out;
                    if ((@:privateAccess ctxOut90.pos) == (@:privateAccess ctxOut90.size)) {
                        (@:privateAccess ctxOut90.__expand(0));
                    }
                    b91 = (@:privateAccess ctxOut90.b);
                    pos91 = (@:privateAccess ctxOut90.pos);
                    @:privateAccess ctxOut90.pos = pos91 + 1;
                    b91[pos91] = 89;
                case BIOME_REACHED_LIGHTHOUSE:
                    ctxOut91 = ctx.out;
                    if ((@:privateAccess ctxOut91.pos) == (@:privateAccess ctxOut91.size)) {
                        (@:privateAccess ctxOut91.__expand(0));
                    }
                    b92 = (@:privateAccess ctxOut91.b);
                    pos92 = (@:privateAccess ctxOut91.pos);
                    @:privateAccess ctxOut91.pos = pos92 + 1;
                    b92[pos92] = 90;
                case BIOME_REACHED_QUEENARENA:
                    ctxOut92 = ctx.out;
                    if ((@:privateAccess ctxOut92.pos) == (@:privateAccess ctxOut92.size)) {
                        (@:privateAccess ctxOut92.__expand(0));
                    }
                    b93 = (@:privateAccess ctxOut92.b);
                    pos93 = (@:privateAccess ctxOut92.pos);
                    @:privateAccess ctxOut92.pos = pos93 + 1;
                    b93[pos93] = 91;
                case FIGHT_BEAT_QUEEN:
                    ctxOut93 = ctx.out;
                    if ((@:privateAccess ctxOut93.pos) == (@:privateAccess ctxOut93.size)) {
                        (@:privateAccess ctxOut93.__expand(0));
                    }
                    b94 = (@:privateAccess ctxOut93.b);
                    pos94 = (@:privateAccess ctxOut93.pos);
                    @:privateAccess ctxOut93.pos = pos94 + 1;
                    b94[pos94] = 92;
                case FIGHT_BEAT_QUEEN_NODAMAGE:
                    ctxOut94 = ctx.out;
                    if ((@:privateAccess ctxOut94.pos) == (@:privateAccess ctxOut94.size)) {
                        (@:privateAccess ctxOut94.__expand(0));
                    }
                    b95 = (@:privateAccess ctxOut94.b);
                    pos95 = (@:privateAccess ctxOut94.pos);
                    @:privateAccess ctxOut94.pos = pos95 + 1;
                    b95[pos95] = 93;
                case FIGHT_BEAT_QUEEN_FALL:
                    ctxOut95 = ctx.out;
                    if ((@:privateAccess ctxOut95.pos) == (@:privateAccess ctxOut95.size)) {
                        (@:privateAccess ctxOut95.__expand(0));
                    }
                    b96 = (@:privateAccess ctxOut95.b);
                    pos96 = (@:privateAccess ctxOut95.pos);
                    @:privateAccess ctxOut95.pos = pos96 + 1;
                    b96[pos96] = 94;
                case FIGHT_BEAT_QUEEN_CARDS:
                    ctxOut96 = ctx.out;
                    if ((@:privateAccess ctxOut96.pos) == (@:privateAccess ctxOut96.size)) {
                        (@:privateAccess ctxOut96.__expand(0));
                    }
                    b97 = (@:privateAccess ctxOut96.b);
                    pos97 = (@:privateAccess ctxOut96.pos);
                    @:privateAccess ctxOut96.pos = pos97 + 1;
                    b97[pos97] = 95;
                case FIGHT_BEAT_QUEEN_COSTUME:
                    ctxOut97 = ctx.out;
                    if ((@:privateAccess ctxOut97.pos) == (@:privateAccess ctxOut97.size)) {
                        (@:privateAccess ctxOut97.__expand(0));
                    }
                    b98 = (@:privateAccess ctxOut97.b);
                    pos98 = (@:privateAccess ctxOut97.pos);
                    @:privateAccess ctxOut97.pos = pos98 + 1;
                    b98[pos98] = 96;
                case FEAT_STAPHY_EVOLVE:
                    ctxOut98 = ctx.out;
                    if ((@:privateAccess ctxOut98.pos) == (@:privateAccess ctxOut98.size)) {
                        (@:privateAccess ctxOut98.__expand(0));
                    }
                    b99 = (@:privateAccess ctxOut98.b);
                    pos99 = (@:privateAccess ctxOut98.pos);
                    @:privateAccess ctxOut98.pos = pos99 + 1;
                    b99[pos99] = 97;
                case FEAT_KILL_PIRATE_CANNON:
                    ctxOut99 = ctx.out;
                    if ((@:privateAccess ctxOut99.pos) == (@:privateAccess ctxOut99.size)) {
                        (@:privateAccess ctxOut99.__expand(0));
                    }
                    b100 = (@:privateAccess ctxOut99.b);
                    pos100 = (@:privateAccess ctxOut99.pos);
                    @:privateAccess ctxOut99.pos = pos100 + 1;
                    b100[pos100] = 98;
                case FEAT_WRECKINGBALL_STRIKE:
                    ctxOut100 = ctx.out;
                    if ((@:privateAccess ctxOut100.pos) == (@:privateAccess ctxOut100.size)) {
                        (@:privateAccess ctxOut100.__expand(0));
                    }
                    b101 = (@:privateAccess ctxOut100.b);
                    pos101 = (@:privateAccess ctxOut100.pos);
                    @:privateAccess ctxOut100.pos = pos101 + 1;
                    b101[pos101] = 99;
                case FEAT_HANDHOOK_SPIKES:
                    ctxOut101 = ctx.out;
                    if ((@:privateAccess ctxOut101.pos) == (@:privateAccess ctxOut101.size)) {
                        (@:privateAccess ctxOut101.__expand(0));
                    }
                    b102 = (@:privateAccess ctxOut101.b);
                    pos102 = (@:privateAccess ctxOut101.pos);
                    @:privateAccess ctxOut101.pos = pos102 + 1;
                    b102[pos102] = 100;
                case FEAT_SHARK_WATER:
                    ctxOut102 = ctx.out;
                    if ((@:privateAccess ctxOut102.pos) == (@:privateAccess ctxOut102.size)) {
                        (@:privateAccess ctxOut102.__expand(0));
                    }
                    b103 = (@:privateAccess ctxOut102.b);
                    pos103 = (@:privateAccess ctxOut102.pos);
                    @:privateAccess ctxOut102.pos = pos103 + 1;
                    b103[pos103] = 101;
                case FEAT_SERVANT_COSTUME:
                    ctxOut103 = ctx.out;
                    if ((@:privateAccess ctxOut103.pos) == (@:privateAccess ctxOut103.size)) {
                        (@:privateAccess ctxOut103.__expand(0));
                    }
                    b104 = (@:privateAccess ctxOut103.b);
                    pos104 = (@:privateAccess ctxOut103.pos);
                    @:privateAccess ctxOut103.pos = pos104 + 1;
                    b104[pos104] = 102;
                case FEAT_TWO_PETS:
                    ctxOut104 = ctx.out;
                    if ((@:privateAccess ctxOut104.pos) == (@:privateAccess ctxOut104.size)) {
                        (@:privateAccess ctxOut104.__expand(0));
                    }
                    b105 = (@:privateAccess ctxOut104.b);
                    pos105 = (@:privateAccess ctxOut104.pos);
                    @:privateAccess ctxOut104.pos = pos105 + 1;
                    b105[pos105] = 103;
                case FEAT_STAPHY_KILL_STAPHY:
                    ctxOut105 = ctx.out;
                    if ((@:privateAccess ctxOut105.pos) == (@:privateAccess ctxOut105.size)) {
                        (@:privateAccess ctxOut105.__expand(0));
                    }
                    b106 = (@:privateAccess ctxOut105.b);
                    pos106 = (@:privateAccess ctxOut105.pos);
                    @:privateAccess ctxOut105.pos = pos106 + 1;
                    b106[pos106] = 104;
                case FIGHT_BEAT_AMAZONS:
                    ctxOut106 = ctx.out;
                    if ((@:privateAccess ctxOut106.pos) == (@:privateAccess ctxOut106.size)) {
                        (@:privateAccess ctxOut106.__expand(0));
                    }
                    b107 = (@:privateAccess ctxOut106.b);
                    pos107 = (@:privateAccess ctxOut106.pos);
                    @:privateAccess ctxOut106.pos = pos107 + 1;
                    b107[pos107] = 105;
                case FIGHT_BEAT_AMAZONS_NODAMAGE:
                    ctxOut107 = ctx.out;
                    if ((@:privateAccess ctxOut107.pos) == (@:privateAccess ctxOut107.size)) {
                        (@:privateAccess ctxOut107.__expand(0));
                    }
                    b108 = (@:privateAccess ctxOut107.b);
                    pos108 = (@:privateAccess ctxOut107.pos);
                    @:privateAccess ctxOut107.pos = pos108 + 1;
                    b108[pos108] = 106;
                case BIOME_REACHED_BANK:
                    ctxOut108 = ctx.out;
                    if ((@:privateAccess ctxOut108.pos) == (@:privateAccess ctxOut108.size)) {
                        (@:privateAccess ctxOut108.__expand(0));
                    }
                    b109 = (@:privateAccess ctxOut108.b);
                    pos109 = (@:privateAccess ctxOut108.pos);
                    @:privateAccess ctxOut108.pos = pos109 + 1;
                    b109[pos109] = 107;
                case FEAT_DEBT:
                    ctxOut109 = ctx.out;
                    if ((@:privateAccess ctxOut109.pos) == (@:privateAccess ctxOut109.size)) {
                        (@:privateAccess ctxOut109.__expand(0));
                    }
                    b110 = (@:privateAccess ctxOut109.b);
                    pos110 = (@:privateAccess ctxOut109.pos);
                    @:privateAccess ctxOut109.pos = pos110 + 1;
                    b110[pos110] = 108;
                case FIGHT_BEAT_MIMIC:
                    ctxOut110 = ctx.out;
                    if ((@:privateAccess ctxOut110.pos) == (@:privateAccess ctxOut110.size)) {
                        (@:privateAccess ctxOut110.__expand(0));
                    }
                    b111 = (@:privateAccess ctxOut110.b);
                    pos111 = (@:privateAccess ctxOut110.pos);
                    @:privateAccess ctxOut110.pos = pos111 + 1;
                    b111[pos111] = 109;
                case BIOME_REACHED_PGARDEN:
                    ctxOut111 = ctx.out;
                    if ((@:privateAccess ctxOut111.pos) == (@:privateAccess ctxOut111.size)) {
                        (@:privateAccess ctxOut111.__expand(0));
                    }
                    b112 = (@:privateAccess ctxOut111.b);
                    pos112 = (@:privateAccess ctxOut111.pos);
                    @:privateAccess ctxOut111.pos = pos112 + 1;
                    b112[pos112] = 110;
                case BIOME_REACHED_PCASTLE:
                    ctxOut112 = ctx.out;
                    if ((@:privateAccess ctxOut112.pos) == (@:privateAccess ctxOut112.size)) {
                        (@:privateAccess ctxOut112.__expand(0));
                    }
                    b113 = (@:privateAccess ctxOut112.b);
                    pos113 = (@:privateAccess ctxOut112.pos);
                    @:privateAccess ctxOut112.pos = pos113 + 1;
                    b113[pos113] = 111;
                case BIOME_REACHED_DEATH:
                    ctxOut113 = ctx.out;
                    if ((@:privateAccess ctxOut113.pos) == (@:privateAccess ctxOut113.size)) {
                        (@:privateAccess ctxOut113.__expand(0));
                    }
                    b114 = (@:privateAccess ctxOut113.b);
                    pos114 = (@:privateAccess ctxOut113.pos);
                    @:privateAccess ctxOut113.pos = pos114 + 1;
                    b114[pos114] = 112;
                case BIOME_REACHED_DOOKU:
                    ctxOut114 = ctx.out;
                    if ((@:privateAccess ctxOut114.pos) == (@:privateAccess ctxOut114.size)) {
                        (@:privateAccess ctxOut114.__expand(0));
                    }
                    b115 = (@:privateAccess ctxOut114.b);
                    pos115 = (@:privateAccess ctxOut114.pos);
                    @:privateAccess ctxOut114.pos = pos115 + 1;
                    b115[pos115] = 113;
                case FIGHT_BEAT_DEATH:
                    ctxOut115 = ctx.out;
                    if ((@:privateAccess ctxOut115.pos) == (@:privateAccess ctxOut115.size)) {
                        (@:privateAccess ctxOut115.__expand(0));
                    }
                    b116 = (@:privateAccess ctxOut115.b);
                    pos116 = (@:privateAccess ctxOut115.pos);
                    @:privateAccess ctxOut115.pos = pos116 + 1;
                    b116[pos116] = 114;
                case FIGHT_BEAT_DEATH_NODAMAGE:
                    ctxOut116 = ctx.out;
                    if ((@:privateAccess ctxOut116.pos) == (@:privateAccess ctxOut116.size)) {
                        (@:privateAccess ctxOut116.__expand(0));
                    }
                    b117 = (@:privateAccess ctxOut116.b);
                    pos117 = (@:privateAccess ctxOut116.pos);
                    @:privateAccess ctxOut116.pos = pos117 + 1;
                    b117[pos117] = 115;
                case FIGHT_BEAT_DOOKU:
                    ctxOut117 = ctx.out;
                    if ((@:privateAccess ctxOut117.pos) == (@:privateAccess ctxOut117.size)) {
                        (@:privateAccess ctxOut117.__expand(0));
                    }
                    b118 = (@:privateAccess ctxOut117.b);
                    pos118 = (@:privateAccess ctxOut117.pos);
                    @:privateAccess ctxOut117.pos = pos118 + 1;
                    b118[pos118] = 116;
                case FIGHT_BEAT_DOOKU_BEAST:
                    ctxOut118 = ctx.out;
                    if ((@:privateAccess ctxOut118.pos) == (@:privateAccess ctxOut118.size)) {
                        (@:privateAccess ctxOut118.__expand(0));
                    }
                    b119 = (@:privateAccess ctxOut118.b);
                    pos119 = (@:privateAccess ctxOut118.pos);
                    @:privateAccess ctxOut118.pos = pos119 + 1;
                    b119[pos119] = 117;
                case FIGHT_BEAT_DOOKU_NODAMAGE:
                    ctxOut119 = ctx.out;
                    if ((@:privateAccess ctxOut119.pos) == (@:privateAccess ctxOut119.size)) {
                        (@:privateAccess ctxOut119.__expand(0));
                    }
                    b120 = (@:privateAccess ctxOut119.b);
                    pos120 = (@:privateAccess ctxOut119.pos);
                    @:privateAccess ctxOut119.pos = pos120 + 1;
                    b120[pos120] = 118;
                case FEAT_CAT_KILL_DEATH:
                    ctxOut120 = ctx.out;
                    if ((@:privateAccess ctxOut120.pos) == (@:privateAccess ctxOut120.size)) {
                        (@:privateAccess ctxOut120.__expand(0));
                    }
                    b121 = (@:privateAccess ctxOut120.b);
                    pos121 = (@:privateAccess ctxOut120.pos);
                    @:privateAccess ctxOut120.pos = pos121 + 1;
                    b121[pos121] = 119;
                case FEAT_AXE_KILL_WWOLF:
                    ctxOut121 = ctx.out;
                    if ((@:privateAccess ctxOut121.pos) == (@:privateAccess ctxOut121.size)) {
                        (@:privateAccess ctxOut121.__expand(0));
                    }
                    b122 = (@:privateAccess ctxOut121.b);
                    pos122 = (@:privateAccess ctxOut121.pos);
                    @:privateAccess ctxOut121.pos = pos122 + 1;
                    b122[pos122] = 120;
                case FEAT_VKILLER_KILL_DOOKU:
                    ctxOut122 = ctx.out;
                    if ((@:privateAccess ctxOut122.pos) == (@:privateAccess ctxOut122.size)) {
                        (@:privateAccess ctxOut122.__expand(0));
                    }
                    b123 = (@:privateAccess ctxOut122.b);
                    pos123 = (@:privateAccess ctxOut122.pos);
                    @:privateAccess ctxOut122.pos = pos123 + 1;
                    b123[pos123] = 121;
                case FEAT_BIBLE_MULTI_HIT:
                    ctxOut123 = ctx.out;
                    if ((@:privateAccess ctxOut123.pos) == (@:privateAccess ctxOut123.size)) {
                        (@:privateAccess ctxOut123.__expand(0));
                    }
                    b124 = (@:privateAccess ctxOut123.b);
                    pos124 = (@:privateAccess ctxOut123.pos);
                    @:privateAccess ctxOut123.pos = pos124 + 1;
                    b124[pos124] = 122;
            }
        }
    }
}

class Direction {
    public static function doUnserialize(ctx: hxbit.Serializer): std.Direction {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return std.Direction.Up;
            case 2:
                return std.Direction.Down;
            case 3:
                return std.Direction.Left;
            case 4:
                return std.Direction.Right;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.Direction): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Up:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Down:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Left:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Right:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
            }
        }
    }
}

class En_BulletTail {
    public static function doUnserialize(ctx: hxbit.Serializer): en.BulletTail {
        var _c: Int;
        var _alpha: Float;
        var _thickness: Null<Float>;
        var float: Float;
        var _sprId: String;
        var _durationFactor: Null<Float>;
        var float2: Float;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.BulletTail.None;
            case 2:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var24: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                _c = ctxInput2.get(ctxInPos2);
                if (_c == 128) {
                    _c = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                _alpha = ctx.input.getFloat(ctx.inPos);
                ctx.inPos += 4;
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var38: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                if (ctxInput3.get(ctxInPos3) == 0) {
                    _thickness = null;
                } else {
                    float = ctx.input.getFloat(ctx.inPos);
                    ctx.inPos += 4;
                    _thickness = float;
                }
                return en.BulletTail.Line(_c, _alpha, _thickness);
            case 3:
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                var var50: Int = ctxInPos4;
                ctx.inPos = ctxInPos4 + 1;
                _c = ctxInput4.get(ctxInPos4);
                if (_c == 128) {
                    _c = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return en.BulletTail.Dots(_c);
            case 4:
                var ctxInput5: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var62: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                _c = ctxInput5.get(ctxInPos5);
                if (_c == 128) {
                    _c = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return en.BulletTail.LineDots(_c);
            case 5:
                var ctxInput6: haxe.io.Bytes = ctx.input;
                var ctxInPos6: Int = ctx.inPos;
                var var74: Int = ctxInPos6;
                ctx.inPos = ctxInPos6 + 1;
                var var76: Int = ctxInput6.get(ctxInPos6);
                if (var76 == 128) {
                    var76 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var76 == 0) {
                    _sprId = null;
                } else {
                    _sprId = ctx.input.getString(ctx.inPos, var76 - 1, null);
                    ctx.inPos += var76 - 1;
                }
                var ctxInput7: haxe.io.Bytes = ctx.input;
                var ctxInPos7: Int = ctx.inPos;
                var var93: Int = ctxInPos7;
                ctx.inPos = ctxInPos7 + 1;
                _c = ctxInput7.get(ctxInPos7);
                if (_c == 128) {
                    _c = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                _alpha = ctx.input.getFloat(ctx.inPos);
                ctx.inPos += 4;
                var ctxInput8: haxe.io.Bytes = ctx.input;
                var ctxInPos8: Int = ctx.inPos;
                var var107: Int = ctxInPos8;
                ctx.inPos = ctxInPos8 + 1;
                if (ctxInput8.get(ctxInPos8) == 0) {
                    _durationFactor = null;
                } else {
                    float2 = ctx.input.getFloat(ctx.inPos);
                    ctx.inPos += 4;
                    _durationFactor = float2;
                }
                return en.BulletTail.Custom(_sprId, _c, _alpha, _durationFactor);
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.BulletTail): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var alpha: Float;
        var c: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var ctxOut7: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var ctxOut8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var var12: Float;
        var ctxOut10: haxe.io.BytesBuffer;
        var bytesAlignBuffer2: hl.Bytes;
        var ctxOut11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var ctxOut15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var ctxOut19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ofString2: haxe.io.Bytes;
        var var236: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var ctxOut24: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var ctxOut27: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        var ctxOut28: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var var344: Float;
        var ctxOut30: haxe.io.BytesBuffer;
        var bytesAlignBuffer4: hl.Bytes;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case None:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Line(enumParam375, enumParam374, thickness):
                    alpha = enumParam374;
                    c = enumParam375;
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                    if ((c : UInt) >= (0 : UInt) && (c : UInt) < (128 : UInt)) {
                        ctxOut4 = ctx.out;
                        if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                            (@:privateAccess ctxOut4.__expand(0));
                        }
                        b5 = (@:privateAccess ctxOut4.b);
                        pos5 = (@:privateAccess ctxOut4.pos);
                        @:privateAccess ctxOut4.pos = pos5 + 1;
                        b5[pos5] = c;
                    } else {
                        ctxOut5 = ctx.out;
                        if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                            (@:privateAccess ctxOut5.__expand(0));
                        }
                        b6 = (@:privateAccess ctxOut5.b);
                        pos6 = (@:privateAccess ctxOut5.pos);
                        @:privateAccess ctxOut5.pos = pos6 + 1;
                        b6[pos6] = 128;
                        ctxOut6 = ctx.out;
                        if ((@:privateAccess ctxOut6.size) < (@:privateAccess ctxOut6.pos) + 4) {
                            (@:privateAccess ctxOut6.__expand(0));
                        }
                        (@:privateAccess ctxOut6.b).setI32((@:privateAccess ctxOut6.pos), c);
                        @:privateAccess ctxOut6.pos += 4;
                    }
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.size) < (@:privateAccess ctxOut7.pos) + 4) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    if ((@:privateAccess ctxOut7.pos) & 3 == 0) {
                        (@:privateAccess ctxOut7.b).setF32((@:privateAccess ctxOut7.pos), alpha);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, alpha);
                        ((@:privateAccess ctxOut7.b)).blit((@:privateAccess ctxOut7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess ctxOut7.pos += 4;
                    if (thickness == null) {
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        b7 = (@:privateAccess ctxOut8.b);
                        pos7 = (@:privateAccess ctxOut8.pos);
                        @:privateAccess ctxOut8.pos = pos7 + 1;
                        b7[pos7] = 0;
                    } else {
                        ctxOut9 = ctx.out;
                        if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                            (@:privateAccess ctxOut9.__expand(0));
                        }
                        b8 = (@:privateAccess ctxOut9.b);
                        pos8 = (@:privateAccess ctxOut9.pos);
                        @:privateAccess ctxOut9.pos = pos8 + 1;
                        b8[pos8] = 1;
                        var12 = cast(thickness, Float);
                        ctxOut10 = ctx.out;
                        if ((@:privateAccess ctxOut10.size) < (@:privateAccess ctxOut10.pos) + 4) {
                            (@:privateAccess ctxOut10.__expand(0));
                        }
                        if ((@:privateAccess ctxOut10.pos) & 3 == 0) {
                            (@:privateAccess ctxOut10.b).setF32((@:privateAccess ctxOut10.pos), var12);
                        } else {
                            bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                            bytesAlignBuffer2.setF32(0, var12);
                            ((@:privateAccess ctxOut10.b)).blit((@:privateAccess ctxOut10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                        }
                        @:privateAccess ctxOut10.pos += 4;
                    }
                case Dots(enumParam376):
                    c = enumParam376;
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut11.b);
                    pos9 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos9 + 1;
                    b9[pos9] = 3;
                    if ((c : UInt) >= (0 : UInt) && (c : UInt) < (128 : UInt)) {
                        ctxOut12 = ctx.out;
                        if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                            (@:privateAccess ctxOut12.__expand(0));
                        }
                        b10 = (@:privateAccess ctxOut12.b);
                        pos10 = (@:privateAccess ctxOut12.pos);
                        @:privateAccess ctxOut12.pos = pos10 + 1;
                        b10[pos10] = c;
                    } else {
                        ctxOut13 = ctx.out;
                        if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                            (@:privateAccess ctxOut13.__expand(0));
                        }
                        b11 = (@:privateAccess ctxOut13.b);
                        pos11 = (@:privateAccess ctxOut13.pos);
                        @:privateAccess ctxOut13.pos = pos11 + 1;
                        b11[pos11] = 128;
                        ctxOut14 = ctx.out;
                        if ((@:privateAccess ctxOut14.size) < (@:privateAccess ctxOut14.pos) + 4) {
                            (@:privateAccess ctxOut14.__expand(0));
                        }
                        (@:privateAccess ctxOut14.b).setI32((@:privateAccess ctxOut14.pos), c);
                        @:privateAccess ctxOut14.pos += 4;
                    }
                case LineDots(enumParam377):
                    c = enumParam377;
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut15.b);
                    pos12 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos12 + 1;
                    b12[pos12] = 4;
                    if ((c : UInt) >= (0 : UInt) && (c : UInt) < (128 : UInt)) {
                        ctxOut16 = ctx.out;
                        if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                            (@:privateAccess ctxOut16.__expand(0));
                        }
                        b13 = (@:privateAccess ctxOut16.b);
                        pos13 = (@:privateAccess ctxOut16.pos);
                        @:privateAccess ctxOut16.pos = pos13 + 1;
                        b13[pos13] = c;
                    } else {
                        ctxOut17 = ctx.out;
                        if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                            (@:privateAccess ctxOut17.__expand(0));
                        }
                        b14 = (@:privateAccess ctxOut17.b);
                        pos14 = (@:privateAccess ctxOut17.pos);
                        @:privateAccess ctxOut17.pos = pos14 + 1;
                        b14[pos14] = 128;
                        ctxOut18 = ctx.out;
                        if ((@:privateAccess ctxOut18.size) < (@:privateAccess ctxOut18.pos) + 4) {
                            (@:privateAccess ctxOut18.__expand(0));
                        }
                        (@:privateAccess ctxOut18.b).setI32((@:privateAccess ctxOut18.pos), c);
                        @:privateAccess ctxOut18.pos += 4;
                    }
                case Custom(sprId, enumParam379, enumParam378, durationFactor):
                    alpha = enumParam378;
                    c = enumParam379;
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut19.b);
                    pos15 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos15 + 1;
                    b15[pos15] = 5;
                    if (sprId == null) {
                        ctxOut20 = ctx.out;
                        if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                            (@:privateAccess ctxOut20.__expand(0));
                        }
                        b16 = (@:privateAccess ctxOut20.b);
                        pos16 = (@:privateAccess ctxOut20.pos);
                        @:privateAccess ctxOut20.pos = pos16 + 1;
                        b16[pos16] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(sprId, null);
                        var236 = ofString2.length + 1;
                        if (var236 >= 0 && var236 < 128) {
                            ctxOut21 = ctx.out;
                            if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                                (@:privateAccess ctxOut21.__expand(0));
                            }
                            b17 = (@:privateAccess ctxOut21.b);
                            pos17 = (@:privateAccess ctxOut21.pos);
                            @:privateAccess ctxOut21.pos = pos17 + 1;
                            b17[pos17] = var236;
                        } else {
                            ctxOut22 = ctx.out;
                            if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                                (@:privateAccess ctxOut22.__expand(0));
                            }
                            b18 = (@:privateAccess ctxOut22.b);
                            pos18 = (@:privateAccess ctxOut22.pos);
                            @:privateAccess ctxOut22.pos = pos18 + 1;
                            b18[pos18] = 128;
                            ctxOut23 = ctx.out;
                            if ((@:privateAccess ctxOut23.size) < (@:privateAccess ctxOut23.pos) + 4) {
                                (@:privateAccess ctxOut23.__expand(0));
                            }
                            (@:privateAccess ctxOut23.b).setI32((@:privateAccess ctxOut23.pos), var236);
                            @:privateAccess ctxOut23.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                    if ((c : UInt) >= (0 : UInt) && (c : UInt) < (128 : UInt)) {
                        ctxOut24 = ctx.out;
                        if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                            (@:privateAccess ctxOut24.__expand(0));
                        }
                        b19 = (@:privateAccess ctxOut24.b);
                        pos19 = (@:privateAccess ctxOut24.pos);
                        @:privateAccess ctxOut24.pos = pos19 + 1;
                        b19[pos19] = c;
                    } else {
                        ctxOut25 = ctx.out;
                        if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                            (@:privateAccess ctxOut25.__expand(0));
                        }
                        b20 = (@:privateAccess ctxOut25.b);
                        pos20 = (@:privateAccess ctxOut25.pos);
                        @:privateAccess ctxOut25.pos = pos20 + 1;
                        b20[pos20] = 128;
                        ctxOut26 = ctx.out;
                        if ((@:privateAccess ctxOut26.size) < (@:privateAccess ctxOut26.pos) + 4) {
                            (@:privateAccess ctxOut26.__expand(0));
                        }
                        (@:privateAccess ctxOut26.b).setI32((@:privateAccess ctxOut26.pos), c);
                        @:privateAccess ctxOut26.pos += 4;
                    }
                    ctxOut27 = ctx.out;
                    if ((@:privateAccess ctxOut27.size) < (@:privateAccess ctxOut27.pos) + 4) {
                        (@:privateAccess ctxOut27.__expand(0));
                    }
                    if ((@:privateAccess ctxOut27.pos) & 3 == 0) {
                        (@:privateAccess ctxOut27.b).setF32((@:privateAccess ctxOut27.pos), alpha);
                    } else {
                        bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer3.setF32(0, alpha);
                        ((@:privateAccess ctxOut27.b)).blit((@:privateAccess ctxOut27.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess ctxOut27.pos += 4;
                    if (durationFactor == null) {
                        ctxOut28 = ctx.out;
                        if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                            (@:privateAccess ctxOut28.__expand(0));
                        }
                        b21 = (@:privateAccess ctxOut28.b);
                        pos21 = (@:privateAccess ctxOut28.pos);
                        @:privateAccess ctxOut28.pos = pos21 + 1;
                        b21[pos21] = 0;
                    } else {
                        ctxOut29 = ctx.out;
                        if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                            (@:privateAccess ctxOut29.__expand(0));
                        }
                        b22 = (@:privateAccess ctxOut29.b);
                        pos22 = (@:privateAccess ctxOut29.pos);
                        @:privateAccess ctxOut29.pos = pos22 + 1;
                        b22[pos22] = 1;
                        var344 = cast(durationFactor, Float);
                        ctxOut30 = ctx.out;
                        if ((@:privateAccess ctxOut30.size) < (@:privateAccess ctxOut30.pos) + 4) {
                            (@:privateAccess ctxOut30.__expand(0));
                        }
                        if ((@:privateAccess ctxOut30.pos) & 3 == 0) {
                            (@:privateAccess ctxOut30.b).setF32((@:privateAccess ctxOut30.pos), var344);
                        } else {
                            bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                            bytesAlignBuffer4.setF32(0, var344);
                            ((@:privateAccess ctxOut30.b)).blit((@:privateAccess ctxOut30.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                        }
                        @:privateAccess ctxOut30.pos += 4;
                    }
            }
        }
    }
}

class En_deco_Dust {
    public static function doUnserialize(ctx: hxbit.Serializer): en.deco.Dust {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.deco.Dust.BigChest;
            case 2:
                return en.deco.Dust.Collector;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.deco.Dust): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case BigChest:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Collector:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
            }
        }
    }
}

class En_inter_zdoor_CliffRuneCombo {
    public static function doUnserialize(ctx: hxbit.Serializer): en.inter.zdoor.CliffRuneCombo {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.inter.zdoor.CliffRuneCombo.AB;
            case 2:
                return en.inter.zdoor.CliffRuneCombo.BC;
            case 3:
                return en.inter.zdoor.CliffRuneCombo.AC;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.inter.zdoor.CliffRuneCombo): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case AB:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case BC:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case AC:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
            }
        }
    }
}

class En_mob_BonusAttackType {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.BonusAttackType {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.BonusAttackType.Melee;
            case 2:
                return en.mob.BonusAttackType.Ranged;
            case 3:
                return en.mob.BonusAttackType.Shield;
            case 4:
                return en.mob.BonusAttackType.Power;
            case 5:
                return en.mob.BonusAttackType.Food;
            case 6:
                return en.mob.BonusAttackType.All;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.BonusAttackType): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Melee:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Ranged:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Shield:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Power:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case Food:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case All:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
            }
        }
    }
}

class En_mob_VacuumState {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.VacuumState {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.VacuumState.Small;
            case 2:
                return en.mob.VacuumState.Medium;
            case 3:
                return en.mob.VacuumState.OofSize;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.VacuumState): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Small:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Medium:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case OofSize:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
            }
        }
    }
}

class En_mob_boss_BCMode {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.BCMode {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.BCMode.Idle;
            case 2:
                return en.mob.boss.BCMode.Stomp;
            case 3:
                return en.mob.boss.BCMode.Spin;
            case 4:
                return en.mob.boss.BCMode.Dash;
            case 5:
                return en.mob.boss.BCMode.FireWalls;
            case 6:
                return en.mob.boss.BCMode.ThrowBomb;
            case 7:
                return en.mob.boss.BCMode.LaserBeam;
            case 8:
                return en.mob.boss.BCMode.EnergyBall;
            case 9:
                return en.mob.boss.BCMode.WaitForDeath;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.BCMode): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Idle:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Stomp:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Spin:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Dash:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case FireWalls:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case ThrowBomb:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case LaserBeam:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case EnergyBall:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case WaitForDeath:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
            }
        }
    }
}

class En_mob_boss_BossAction {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.BossAction {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.BossAction.Idle;
            case 2:
                return en.mob.boss.BossAction.Run;
            case 3:
                return en.mob.boss.BossAction.Walk;
            case 4:
                return en.mob.boss.BossAction.Fall;
            case 5:
                return en.mob.boss.BossAction.Attack;
            case 6:
                return en.mob.boss.BossAction.Hoe;
            case 7:
                return en.mob.boss.BossAction.PitchFork;
            case 8:
                return en.mob.boss.BossAction.Sickles;
            case 9:
                return en.mob.boss.BossAction.SicklesStun;
            case 10:
                return en.mob.boss.BossAction.Shovel;
            case 11:
                return en.mob.boss.BossAction.ShovelAtk;
            case 12:
                return en.mob.boss.BossAction.ShovelUp;
            case 13:
                return en.mob.boss.BossAction.ShovelAppear;
            case 14:
                return en.mob.boss.BossAction.ShovelDisappear;
            case 15:
                return en.mob.boss.BossAction.Vine;
            case 16:
                return en.mob.boss.BossAction.Spore;
            case 17:
                return en.mob.boss.BossAction.JumpLoad;
            case 18:
                return en.mob.boss.BossAction.Jump;
            case 19:
                return en.mob.boss.BossAction.Land;
            case 20:
                return en.mob.boss.BossAction.Dashing;
            case 21:
                return en.mob.boss.BossAction.DigUp;
            case 22:
                return en.mob.boss.BossAction.DigDown;
            case 23:
                return en.mob.boss.BossAction.Stun;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.BossAction): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Idle:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Run:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Walk:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Fall:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case Attack:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case Hoe:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case PitchFork:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case Sickles:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case SicklesStun:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case Shovel:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case ShovelAtk:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
                case ShovelUp:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut13.b);
                    pos14 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos14 + 1;
                    b14[pos14] = 12;
                case ShovelAppear:
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut14.b);
                    pos15 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos15 + 1;
                    b15[pos15] = 13;
                case ShovelDisappear:
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut15.b);
                    pos16 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos16 + 1;
                    b16[pos16] = 14;
                case Vine:
                    ctxOut16 = ctx.out;
                    if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                        (@:privateAccess ctxOut16.__expand(0));
                    }
                    b17 = (@:privateAccess ctxOut16.b);
                    pos17 = (@:privateAccess ctxOut16.pos);
                    @:privateAccess ctxOut16.pos = pos17 + 1;
                    b17[pos17] = 15;
                case Spore:
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b18 = (@:privateAccess ctxOut17.b);
                    pos18 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos18 + 1;
                    b18[pos18] = 16;
                case JumpLoad:
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b19 = (@:privateAccess ctxOut18.b);
                    pos19 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos19 + 1;
                    b19[pos19] = 17;
                case Jump:
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b20 = (@:privateAccess ctxOut19.b);
                    pos20 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos20 + 1;
                    b20[pos20] = 18;
                case Land:
                    ctxOut20 = ctx.out;
                    if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                        (@:privateAccess ctxOut20.__expand(0));
                    }
                    b21 = (@:privateAccess ctxOut20.b);
                    pos21 = (@:privateAccess ctxOut20.pos);
                    @:privateAccess ctxOut20.pos = pos21 + 1;
                    b21[pos21] = 19;
                case Dashing:
                    ctxOut21 = ctx.out;
                    if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                        (@:privateAccess ctxOut21.__expand(0));
                    }
                    b22 = (@:privateAccess ctxOut21.b);
                    pos22 = (@:privateAccess ctxOut21.pos);
                    @:privateAccess ctxOut21.pos = pos22 + 1;
                    b22[pos22] = 20;
                case DigUp:
                    ctxOut22 = ctx.out;
                    if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                        (@:privateAccess ctxOut22.__expand(0));
                    }
                    b23 = (@:privateAccess ctxOut22.b);
                    pos23 = (@:privateAccess ctxOut22.pos);
                    @:privateAccess ctxOut22.pos = pos23 + 1;
                    b23[pos23] = 21;
                case DigDown:
                    ctxOut23 = ctx.out;
                    if ((@:privateAccess ctxOut23.pos) == (@:privateAccess ctxOut23.size)) {
                        (@:privateAccess ctxOut23.__expand(0));
                    }
                    b24 = (@:privateAccess ctxOut23.b);
                    pos24 = (@:privateAccess ctxOut23.pos);
                    @:privateAccess ctxOut23.pos = pos24 + 1;
                    b24[pos24] = 22;
                case Stun:
                    ctxOut24 = ctx.out;
                    if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                        (@:privateAccess ctxOut24.__expand(0));
                    }
                    b25 = (@:privateAccess ctxOut24.b);
                    pos25 = (@:privateAccess ctxOut24.pos);
                    @:privateAccess ctxOut24.pos = pos25 + 1;
                    b25[pos25] = 23;
            }
        }
    }
}

class En_mob_boss_DookuAction {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.DookuAction {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.DookuAction.Idle;
            case 2:
                return en.mob.boss.DookuAction.Cc;
            case 3:
                return en.mob.boss.DookuAction.ShootGrid;
            case 4:
                return en.mob.boss.DookuAction.ShootAng;
            case 5:
                return en.mob.boss.DookuAction.GroundPillar;
            case 6:
                return en.mob.boss.DookuAction.MagmaBall;
            case 7:
                return en.mob.boss.DookuAction.BatVolley;
            case 8:
                return en.mob.boss.DookuAction.ShadowStep;
            case 9:
                return en.mob.boss.DookuAction.Teleport;
            case 10:
                return en.mob.boss.DookuAction.Grab;
            case 11:
                return en.mob.boss.DookuAction.SoulEater;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.DookuAction): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Idle:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Cc:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case ShootGrid:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case ShootAng:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case GroundPillar:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case MagmaBall:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case BatVolley:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case ShadowStep:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case Teleport:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case Grab:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case SoulEater:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
            }
        }
    }
}

class En_mob_boss_DookuBeastAction {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.DookuBeastAction {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.DookuBeastAction.Idle;
            case 2:
                return en.mob.boss.DookuBeastAction.HeadLaser;
            case 3:
                return en.mob.boss.DookuBeastAction.OnHeroHeadLaser;
            case 4:
                return en.mob.boss.DookuBeastAction.TargetedHeadLaser;
            case 5:
                return en.mob.boss.DookuBeastAction.ScreenFlight;
            case 6:
                return en.mob.boss.DookuBeastAction.SpawnMobs;
            case 7:
                return en.mob.boss.DookuBeastAction.WallRocks;
            case 8:
                return en.mob.boss.DookuBeastAction.GrabWall;
            case 9:
                return en.mob.boss.DookuBeastAction.PfStompFromBg;
            case 10:
                return en.mob.boss.DookuBeastAction.PfStomp;
            case 11:
                return en.mob.boss.DookuBeastAction.PhaseAttack;
            case 12:
                return en.mob.boss.DookuBeastAction.PhaseAttackEnd;
            case 13:
                return en.mob.boss.DookuBeastAction.GoBackground;
            case 14:
                return en.mob.boss.DookuBeastAction.FireBall;
            case 15:
                return en.mob.boss.DookuBeastAction.KindleFire;
            case 16:
                return en.mob.boss.DookuBeastAction.BatVolley;
            case 17:
                return en.mob.boss.DookuBeastAction.Grab;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.DookuBeastAction): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Idle:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case HeadLaser:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case OnHeroHeadLaser:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case TargetedHeadLaser:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case ScreenFlight:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case SpawnMobs:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case WallRocks:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case GrabWall:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case PfStompFromBg:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case PfStomp:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case PhaseAttack:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
                case PhaseAttackEnd:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut13.b);
                    pos14 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos14 + 1;
                    b14[pos14] = 12;
                case GoBackground:
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut14.b);
                    pos15 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos15 + 1;
                    b15[pos15] = 13;
                case FireBall:
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut15.b);
                    pos16 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos16 + 1;
                    b16[pos16] = 14;
                case KindleFire:
                    ctxOut16 = ctx.out;
                    if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                        (@:privateAccess ctxOut16.__expand(0));
                    }
                    b17 = (@:privateAccess ctxOut16.b);
                    pos17 = (@:privateAccess ctxOut16.pos);
                    @:privateAccess ctxOut16.pos = pos17 + 1;
                    b17[pos17] = 15;
                case BatVolley:
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b18 = (@:privateAccess ctxOut17.b);
                    pos18 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos18 + 1;
                    b18[pos18] = 16;
                case Grab:
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b19 = (@:privateAccess ctxOut18.b);
                    pos19 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos19 + 1;
                    b19[pos19] = 17;
            }
        }
    }
}

class En_mob_boss_KHAction {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.KHAction {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.KHAction.KH_Wait;
            case 2:
                return en.mob.boss.KHAction.KH_HeavyCC;
            case 3:
                return en.mob.boss.KHAction.KH_CircularCC;
            case 4:
                return en.mob.boss.KHAction.KH_StompCC;
            case 5:
                return en.mob.boss.KHAction.KH_ChargeCC;
            case 6:
                return en.mob.boss.KHAction.KH_ChargePush;
            case 7:
                return en.mob.boss.KHAction.KH_Grenade;
            case 8:
                return en.mob.boss.KHAction.KH_MegaBomb;
            case 9:
                return en.mob.boss.KHAction.KH_GlobalStomp;
            case 10:
                return en.mob.boss.KHAction.KH_NextPhase;
            case 11:
                return en.mob.boss.KHAction.KH_OutOfCombat;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.KHAction): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case KH_Wait:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case KH_HeavyCC:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case KH_CircularCC:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case KH_StompCC:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case KH_ChargeCC:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case KH_ChargePush:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case KH_Grenade:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case KH_MegaBomb:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case KH_GlobalStomp:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case KH_NextPhase:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case KH_OutOfCombat:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
            }
        }
    }
}

class En_mob_boss_Phase {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.Phase {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.Phase.Wait;
            case 2:
                return en.mob.boss.Phase.HoeFork;
            case 3:
                return en.mob.boss.Phase.HoeForkSickles;
            case 4:
                return en.mob.boss.Phase.HoeForkSicklesShovel;
            case 5:
                return en.mob.boss.Phase.HoeForkSicklesShovelPlant;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.Phase): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Wait:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case HoeFork:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case HoeForkSickles:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case HoeForkSicklesShovel:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case HoeForkSicklesShovelPlant:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
            }
        }
    }
}

class En_mob_boss_giant_GHAction {
    public static function doUnserialize(ctx: hxbit.Serializer): en.mob.boss.giant.GHAction {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return en.mob.boss.giant.GHAction.GH_Idle;
            case 2:
                return en.mob.boss.giant.GHAction.GH_Grounded;
            case 3:
                return en.mob.boss.giant.GHAction.GH_Stomp;
            case 4:
                return en.mob.boss.giant.GHAction.GH_DoubleStomp;
            case 5:
                return en.mob.boss.giant.GHAction.GH_Swipe;
            case 6:
                return en.mob.boss.giant.GHAction.GH_ShootGrid;
            case 7:
                return en.mob.boss.giant.GHAction.GH_ChargeSuper;
            case 8:
                return en.mob.boss.giant.GHAction.GH_BulletHell;
            case 9:
                return en.mob.boss.giant.GHAction.GH_StompHell;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: en.mob.boss.giant.GHAction): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case GH_Idle:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case GH_Grounded:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case GH_Stomp:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case GH_DoubleStomp:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case GH_Swipe:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case GH_ShootGrid:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case GH_ChargeSuper:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case GH_BulletHell:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case GH_StompHell:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
            }
        }
    }
}

class Level_GameplayMod {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_GameplayMod {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return Pkg_level_GameplayMod.ForcedDarkness;
            case 2:
                return Pkg_level_GameplayMod.DeathBombs;
            case 3:
                return Pkg_level_GameplayMod.ExplodingDoors;
            case 4:
                return Pkg_level_GameplayMod.BloodThirst;
            case 5:
                return Pkg_level_GameplayMod.FullPoison;
            case 6:
                return Pkg_level_GameplayMod.ChickenLightning;
            case 7:
                return Pkg_level_GameplayMod.ExtraFlyingBois;
            case 8:
                return Pkg_level_GameplayMod.InvisibleMobs;
            case 9:
                return Pkg_level_GameplayMod.BulletHell;
            case 10:
                return Pkg_level_GameplayMod.SpikedMushrooms;
            case 11:
                return Pkg_level_GameplayMod.SuperJumps;
            case 12:
                return Pkg_level_GameplayMod.RandomEquipment;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_GameplayMod): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case ForcedDarkness:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case DeathBombs:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case ExplodingDoors:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case BloodThirst:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case FullPoison:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case ChickenLightning:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case ExtraFlyingBois:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case InvisibleMobs:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case BulletHell:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case SpikedMushrooms:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case SuperJumps:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
                case RandomEquipment:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut13.b);
                    pos14 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos14 + 1;
                    b14[pos14] = 12;
            }
        }
    }
}

class Level_LoreEvent {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_LoreEvent {
        var _l: String;
        var _at: String;
        var _str: String;
        var _c: Null<Int>;
        var ctxInput7: haxe.io.Bytes;
        var ctxInPos7: Int;
        var var99: Int;
        var var101: Int;
        var _eid: String;
        var _id: String;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return Pkg_level_LoreEvent.LE_CdbLineStart;
            case 2:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var28: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                var var30: Int = ctxInput2.get(ctxInPos2);
                if (var30 == 128) {
                    var30 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var30 == 0) {
                    _l = null;
                } else {
                    _l = ctx.input.getString(ctx.inPos, var30 - 1, null);
                    ctx.inPos += var30 - 1;
                }
                return Pkg_level_LoreEvent.LE_ChangeLabel(_l);
            case 3:
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var46: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                var var48: Int = ctxInput3.get(ctxInPos3);
                if (var48 == 128) {
                    var48 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var48 == 0) {
                    _at = null;
                } else {
                    _at = ctx.input.getString(ctx.inPos, var48 - 1, null);
                    ctx.inPos += var48 - 1;
                }
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                ctx.inPos = ctxInPos4 + 1;
                var _opposite: Bool = ctxInput4.get(ctxInPos4) != 0;
                return Pkg_level_LoreEvent.LE_Look(_at, _opposite);
            case 4:
                var ctxInput5: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var73: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                var var75: Int = ctxInput5.get(ctxInPos5);
                if (var75 == 128) {
                    var75 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var75 == 0) {
                    _str = null;
                } else {
                    _str = ctx.input.getString(ctx.inPos, var75 - 1, null);
                    ctx.inPos += var75 - 1;
                }
                var ctxInput6: haxe.io.Bytes = ctx.input;
                var ctxInPos6: Int = ctx.inPos;
                var var93: Int = ctxInPos6;
                ctx.inPos = ctxInPos6 + 1;
                var get2: Int = ctxInput6.get(ctxInPos6);
                if (get2 == 0) {
                    _c = null;
                } else {
                    ctxInput7 = ctx.input;
                    ctxInPos7 = ctx.inPos;
                    var99 = ctxInPos7;
                    ctx.inPos = ctxInPos7 + 1;
                    var101 = ctxInput7.get(ctxInPos7);
                    if (var101 == 128) {
                        var101 = ctx.input.getInt32(ctx.inPos);
                        ctx.inPos += 4;
                    }
                    _c = var101;
                }
                var ctxInput8: haxe.io.Bytes = ctx.input;
                var ctxInPos8: Int = ctx.inPos;
                ctx.inPos = ctxInPos8 + 1;
                var _isSpeech: Bool = ctxInput8.get(ctxInPos8) != 0;
                return Pkg_level_LoreEvent.LE_Text(_str, _c, _isSpeech);
            case 5:
                var _i: tool.InventItem = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                return Pkg_level_LoreEvent.LE_InvItem(_i);
            case 6:
                var ctxInput9: haxe.io.Bytes = ctx.input;
                var ctxInPos9: Int = ctx.inPos;
                var var119: Int = ctxInPos9;
                ctx.inPos = ctxInPos9 + 1;
                var _v: Int = ctxInput9.get(ctxInPos9);
                if (_v == 128) {
                    _v = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return Pkg_level_LoreEvent.LE_Gold(_v);
            case 7:
                return Pkg_level_LoreEvent.LE_GlobalRoomLoot;
            case 8:
                var ctxInput10: haxe.io.Bytes = ctx.input;
                var ctxInPos10: Int = ctx.inPos;
                var var132: Int = ctxInPos10;
                ctx.inPos = ctxInPos10 + 1;
                var var134: Int = ctxInput10.get(ctxInPos10);
                if (var134 == 128) {
                    var134 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var134 == 0) {
                    _eid = null;
                } else {
                    _eid = ctx.input.getString(ctx.inPos, var134 - 1, null);
                    ctx.inPos += var134 - 1;
                }
                return Pkg_level_LoreEvent.LE_ExaminableLoot(_eid);
            case 9:
                var ctxInput11: haxe.io.Bytes = ctx.input;
                var ctxInPos11: Int = ctx.inPos;
                var var153: Int = ctxInPos11;
                ctx.inPos = ctxInPos11 + 1;
                var var155: Int = ctxInput11.get(ctxInPos11);
                if (var155 == 128) {
                    var155 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var155 == 0) {
                    _id = null;
                } else {
                    _id = ctx.input.getString(ctx.inPos, var155 - 1, null);
                    ctx.inPos += var155 - 1;
                }
                var _spd: Float = ctx.input.getFloat(ctx.inPos);
                ctx.inPos += 4;
                var ctxInput12: haxe.io.Bytes = ctx.input;
                var ctxInPos12: Int = ctx.inPos;
                ctx.inPos = ctxInPos12 + 1;
                var _loop: Bool = ctxInput12.get(ctxInPos12) != 0;
                var ctxInput13: haxe.io.Bytes = ctx.input;
                var ctxInPos13: Int = ctx.inPos;
                ctx.inPos = ctxInPos13 + 1;
                var _stopLastFrame: Bool = ctxInput13.get(ctxInPos13) != 0;
                return Pkg_level_LoreEvent.LE_Anim(_id, _spd, _loop, _stopLastFrame);
            case 10:
                return Pkg_level_LoreEvent.LE_DisableCdbLine;
            case 11:
                return Pkg_level_LoreEvent.LE_DestroyExaminable;
            case 12:
                var _sec: Float = ctx.input.getFloat(ctx.inPos);
                ctx.inPos += 4;
                return Pkg_level_LoreEvent.LE_Pause(_sec);
            case 13:
                var ctxInput14: haxe.io.Bytes = ctx.input;
                var ctxInPos14: Int = ctx.inPos;
                var var199: Int = ctxInPos14;
                ctx.inPos = ctxInPos14 + 1;
                var var201: Int = ctxInput14.get(ctxInPos14);
                if (var201 == 128) {
                    var201 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var201 == 0) {
                    _id = null;
                } else {
                    _id = ctx.input.getString(ctx.inPos, var201 - 1, null);
                    ctx.inPos += var201 - 1;
                }
                return Pkg_level_LoreEvent.LE_CustomLoreEvent(_id);
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_LoreEvent): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ofString2: haxe.io.Bytes;
        var var56: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var ctxOut8: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ofString3: haxe.io.Bytes;
        var var112: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var var147: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ofString4: haxe.io.Bytes;
        var var178: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var ctxOut19: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var var231: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var var262: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut28: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var ctxOut30: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ofString5: haxe.io.Bytes;
        var var350: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var id: String;
        var ctxOut36: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ofString6: haxe.io.Bytes;
        var var407: Int;
        var ctxOut38: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ctxOut39: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut40: haxe.io.BytesBuffer;
        var ctxOut41: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var var465: Int;
        var ctxOut42: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var var474: Int;
        var ctxOut43: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var ctxOut44: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var ctxOut45: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ctxOut46: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var ctxOut47: haxe.io.BytesBuffer;
        var bytesAlignBuffer2: hl.Bytes;
        var ctxOut48: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var ctxOut49: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var ofString7: haxe.io.Bytes;
        var var558: Int;
        var ctxOut50: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var ctxOut51: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var ctxOut52: haxe.io.BytesBuffer;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case LE_CdbLineStart:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case LE_ChangeLabel(l):
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                    if (l == null) {
                        ctxOut4 = ctx.out;
                        if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                            (@:privateAccess ctxOut4.__expand(0));
                        }
                        b5 = (@:privateAccess ctxOut4.b);
                        pos5 = (@:privateAccess ctxOut4.pos);
                        @:privateAccess ctxOut4.pos = pos5 + 1;
                        b5[pos5] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(l, null);
                        var56 = ofString2.length + 1;
                        if (var56 >= 0 && var56 < 128) {
                            ctxOut5 = ctx.out;
                            if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                                (@:privateAccess ctxOut5.__expand(0));
                            }
                            b6 = (@:privateAccess ctxOut5.b);
                            pos6 = (@:privateAccess ctxOut5.pos);
                            @:privateAccess ctxOut5.pos = pos6 + 1;
                            b6[pos6] = var56;
                        } else {
                            ctxOut6 = ctx.out;
                            if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                                (@:privateAccess ctxOut6.__expand(0));
                            }
                            b7 = (@:privateAccess ctxOut6.b);
                            pos7 = (@:privateAccess ctxOut6.pos);
                            @:privateAccess ctxOut6.pos = pos7 + 1;
                            b7[pos7] = 128;
                            ctxOut7 = ctx.out;
                            if ((@:privateAccess ctxOut7.size) < (@:privateAccess ctxOut7.pos) + 4) {
                                (@:privateAccess ctxOut7.__expand(0));
                            }
                            (@:privateAccess ctxOut7.b).setI32((@:privateAccess ctxOut7.pos), var56);
                            @:privateAccess ctxOut7.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                case LE_Look(at, opposite):
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut8.b);
                    pos8 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos8 + 1;
                    b8[pos8] = 3;
                    if (at == null) {
                        ctxOut9 = ctx.out;
                        if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                            (@:privateAccess ctxOut9.__expand(0));
                        }
                        b9 = (@:privateAccess ctxOut9.b);
                        pos9 = (@:privateAccess ctxOut9.pos);
                        @:privateAccess ctxOut9.pos = pos9 + 1;
                        b9[pos9] = 0;
                    } else {
                        ofString3 = haxe.io.Bytes.ofString(at, null);
                        var112 = ofString3.length + 1;
                        if (var112 >= 0 && var112 < 128) {
                            ctxOut10 = ctx.out;
                            if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                                (@:privateAccess ctxOut10.__expand(0));
                            }
                            b10 = (@:privateAccess ctxOut10.b);
                            pos10 = (@:privateAccess ctxOut10.pos);
                            @:privateAccess ctxOut10.pos = pos10 + 1;
                            b10[pos10] = var112;
                        } else {
                            ctxOut11 = ctx.out;
                            if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                                (@:privateAccess ctxOut11.__expand(0));
                            }
                            b11 = (@:privateAccess ctxOut11.b);
                            pos11 = (@:privateAccess ctxOut11.pos);
                            @:privateAccess ctxOut11.pos = pos11 + 1;
                            b11[pos11] = 128;
                            ctxOut12 = ctx.out;
                            if ((@:privateAccess ctxOut12.size) < (@:privateAccess ctxOut12.pos) + 4) {
                                (@:privateAccess ctxOut12.__expand(0));
                            }
                            (@:privateAccess ctxOut12.b).setI32((@:privateAccess ctxOut12.pos), var112);
                            @:privateAccess ctxOut12.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                    }
                    var147 = (opposite ? 1 : 0);
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut13.b);
                    pos12 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos12 + 1;
                    b12[pos12] = var147;
                case LE_Text(str, c, isSpeech):
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut14.b);
                    pos13 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos13 + 1;
                    b13[pos13] = 4;
                    if (str == null) {
                        ctxOut15 = ctx.out;
                        if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                            (@:privateAccess ctxOut15.__expand(0));
                        }
                        b14 = (@:privateAccess ctxOut15.b);
                        pos14 = (@:privateAccess ctxOut15.pos);
                        @:privateAccess ctxOut15.pos = pos14 + 1;
                        b14[pos14] = 0;
                    } else {
                        ofString4 = haxe.io.Bytes.ofString(str, null);
                        var178 = ofString4.length + 1;
                        if (var178 >= 0 && var178 < 128) {
                            ctxOut16 = ctx.out;
                            if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                                (@:privateAccess ctxOut16.__expand(0));
                            }
                            b15 = (@:privateAccess ctxOut16.b);
                            pos15 = (@:privateAccess ctxOut16.pos);
                            @:privateAccess ctxOut16.pos = pos15 + 1;
                            b15[pos15] = var178;
                        } else {
                            ctxOut17 = ctx.out;
                            if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                                (@:privateAccess ctxOut17.__expand(0));
                            }
                            b16 = (@:privateAccess ctxOut17.b);
                            pos16 = (@:privateAccess ctxOut17.pos);
                            @:privateAccess ctxOut17.pos = pos16 + 1;
                            b16[pos16] = 128;
                            ctxOut18 = ctx.out;
                            if ((@:privateAccess ctxOut18.size) < (@:privateAccess ctxOut18.pos) + 4) {
                                (@:privateAccess ctxOut18.__expand(0));
                            }
                            (@:privateAccess ctxOut18.b).setI32((@:privateAccess ctxOut18.pos), var178);
                            @:privateAccess ctxOut18.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                    }
                    if (c == null) {
                        ctxOut19 = ctx.out;
                        if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                            (@:privateAccess ctxOut19.__expand(0));
                        }
                        b17 = (@:privateAccess ctxOut19.b);
                        pos17 = (@:privateAccess ctxOut19.pos);
                        @:privateAccess ctxOut19.pos = pos17 + 1;
                        b17[pos17] = 0;
                    } else {
                        ctxOut20 = ctx.out;
                        if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                            (@:privateAccess ctxOut20.__expand(0));
                        }
                        b18 = (@:privateAccess ctxOut20.b);
                        pos18 = (@:privateAccess ctxOut20.pos);
                        @:privateAccess ctxOut20.pos = pos18 + 1;
                        b18[pos18] = 1;
                        var231 = cast(c, Int);
                        if (var231 >= 0 && var231 < 128) {
                            ctxOut21 = ctx.out;
                            if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                                (@:privateAccess ctxOut21.__expand(0));
                            }
                            b19 = (@:privateAccess ctxOut21.b);
                            pos19 = (@:privateAccess ctxOut21.pos);
                            @:privateAccess ctxOut21.pos = pos19 + 1;
                            b19[pos19] = var231;
                        } else {
                            ctxOut22 = ctx.out;
                            if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                                (@:privateAccess ctxOut22.__expand(0));
                            }
                            b20 = (@:privateAccess ctxOut22.b);
                            pos20 = (@:privateAccess ctxOut22.pos);
                            @:privateAccess ctxOut22.pos = pos20 + 1;
                            b20[pos20] = 128;
                            ctxOut23 = ctx.out;
                            if ((@:privateAccess ctxOut23.size) < (@:privateAccess ctxOut23.pos) + 4) {
                                (@:privateAccess ctxOut23.__expand(0));
                            }
                            (@:privateAccess ctxOut23.b).setI32((@:privateAccess ctxOut23.pos), var231);
                            @:privateAccess ctxOut23.pos += 4;
                        }
                    }
                    var262 = (isSpeech ? 1 : 0);
                    ctxOut24 = ctx.out;
                    if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                        (@:privateAccess ctxOut24.__expand(0));
                    }
                    b21 = (@:privateAccess ctxOut24.b);
                    pos21 = (@:privateAccess ctxOut24.pos);
                    @:privateAccess ctxOut24.pos = pos21 + 1;
                    b21[pos21] = var262;
                case LE_InvItem(i):
                    ctxOut25 = ctx.out;
                    if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                        (@:privateAccess ctxOut25.__expand(0));
                    }
                    b22 = (@:privateAccess ctxOut25.b);
                    pos22 = (@:privateAccess ctxOut25.pos);
                    @:privateAccess ctxOut25.pos = pos22 + 1;
                    b22[pos22] = 5;
                    ctx.addKnownRef(i);
                case LE_Gold(v1):
                    ctxOut26 = ctx.out;
                    if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                        (@:privateAccess ctxOut26.__expand(0));
                    }
                    b23 = (@:privateAccess ctxOut26.b);
                    pos23 = (@:privateAccess ctxOut26.pos);
                    @:privateAccess ctxOut26.pos = pos23 + 1;
                    b23[pos23] = 6;
                    if (v1 >= 0 && v1 < 128) {
                        ctxOut27 = ctx.out;
                        if ((@:privateAccess ctxOut27.pos) == (@:privateAccess ctxOut27.size)) {
                            (@:privateAccess ctxOut27.__expand(0));
                        }
                        b24 = (@:privateAccess ctxOut27.b);
                        pos24 = (@:privateAccess ctxOut27.pos);
                        @:privateAccess ctxOut27.pos = pos24 + 1;
                        b24[pos24] = v1;
                    } else {
                        ctxOut28 = ctx.out;
                        if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                            (@:privateAccess ctxOut28.__expand(0));
                        }
                        b25 = (@:privateAccess ctxOut28.b);
                        pos25 = (@:privateAccess ctxOut28.pos);
                        @:privateAccess ctxOut28.pos = pos25 + 1;
                        b25[pos25] = 128;
                        ctxOut29 = ctx.out;
                        if ((@:privateAccess ctxOut29.size) < (@:privateAccess ctxOut29.pos) + 4) {
                            (@:privateAccess ctxOut29.__expand(0));
                        }
                        (@:privateAccess ctxOut29.b).setI32((@:privateAccess ctxOut29.pos), v1);
                        @:privateAccess ctxOut29.pos += 4;
                    }
                case LE_GlobalRoomLoot:
                    ctxOut30 = ctx.out;
                    if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                        (@:privateAccess ctxOut30.__expand(0));
                    }
                    b26 = (@:privateAccess ctxOut30.b);
                    pos26 = (@:privateAccess ctxOut30.pos);
                    @:privateAccess ctxOut30.pos = pos26 + 1;
                    b26[pos26] = 7;
                case LE_ExaminableLoot(eid):
                    ctxOut31 = ctx.out;
                    if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                        (@:privateAccess ctxOut31.__expand(0));
                    }
                    b27 = (@:privateAccess ctxOut31.b);
                    pos27 = (@:privateAccess ctxOut31.pos);
                    @:privateAccess ctxOut31.pos = pos27 + 1;
                    b27[pos27] = 8;
                    if (eid == null) {
                        ctxOut32 = ctx.out;
                        if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                            (@:privateAccess ctxOut32.__expand(0));
                        }
                        b28 = (@:privateAccess ctxOut32.b);
                        pos28 = (@:privateAccess ctxOut32.pos);
                        @:privateAccess ctxOut32.pos = pos28 + 1;
                        b28[pos28] = 0;
                    } else {
                        ofString5 = haxe.io.Bytes.ofString(eid, null);
                        var350 = ofString5.length + 1;
                        if (var350 >= 0 && var350 < 128) {
                            ctxOut33 = ctx.out;
                            if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                                (@:privateAccess ctxOut33.__expand(0));
                            }
                            b29 = (@:privateAccess ctxOut33.b);
                            pos29 = (@:privateAccess ctxOut33.pos);
                            @:privateAccess ctxOut33.pos = pos29 + 1;
                            b29[pos29] = var350;
                        } else {
                            ctxOut34 = ctx.out;
                            if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                                (@:privateAccess ctxOut34.__expand(0));
                            }
                            b30 = (@:privateAccess ctxOut34.b);
                            pos30 = (@:privateAccess ctxOut34.pos);
                            @:privateAccess ctxOut34.pos = pos30 + 1;
                            b30[pos30] = 128;
                            ctxOut35 = ctx.out;
                            if ((@:privateAccess ctxOut35.size) < (@:privateAccess ctxOut35.pos) + 4) {
                                (@:privateAccess ctxOut35.__expand(0));
                            }
                            (@:privateAccess ctxOut35.b).setI32((@:privateAccess ctxOut35.pos), var350);
                            @:privateAccess ctxOut35.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                    }
                case LE_Anim(enumParam603, spd, loop, stopLastFrame):
                    id = enumParam603;
                    ctxOut36 = ctx.out;
                    if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                        (@:privateAccess ctxOut36.__expand(0));
                    }
                    b31 = (@:privateAccess ctxOut36.b);
                    pos31 = (@:privateAccess ctxOut36.pos);
                    @:privateAccess ctxOut36.pos = pos31 + 1;
                    b31[pos31] = 9;
                    if (id == null) {
                        ctxOut37 = ctx.out;
                        if ((@:privateAccess ctxOut37.pos) == (@:privateAccess ctxOut37.size)) {
                            (@:privateAccess ctxOut37.__expand(0));
                        }
                        b32 = (@:privateAccess ctxOut37.b);
                        pos32 = (@:privateAccess ctxOut37.pos);
                        @:privateAccess ctxOut37.pos = pos32 + 1;
                        b32[pos32] = 0;
                    } else {
                        ofString6 = haxe.io.Bytes.ofString(id, null);
                        var407 = ofString6.length + 1;
                        if (var407 >= 0 && var407 < 128) {
                            ctxOut38 = ctx.out;
                            if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                                (@:privateAccess ctxOut38.__expand(0));
                            }
                            b33 = (@:privateAccess ctxOut38.b);
                            pos33 = (@:privateAccess ctxOut38.pos);
                            @:privateAccess ctxOut38.pos = pos33 + 1;
                            b33[pos33] = var407;
                        } else {
                            ctxOut39 = ctx.out;
                            if ((@:privateAccess ctxOut39.pos) == (@:privateAccess ctxOut39.size)) {
                                (@:privateAccess ctxOut39.__expand(0));
                            }
                            b34 = (@:privateAccess ctxOut39.b);
                            pos34 = (@:privateAccess ctxOut39.pos);
                            @:privateAccess ctxOut39.pos = pos34 + 1;
                            b34[pos34] = 128;
                            ctxOut40 = ctx.out;
                            if ((@:privateAccess ctxOut40.size) < (@:privateAccess ctxOut40.pos) + 4) {
                                (@:privateAccess ctxOut40.__expand(0));
                            }
                            (@:privateAccess ctxOut40.b).setI32((@:privateAccess ctxOut40.pos), var407);
                            @:privateAccess ctxOut40.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                    }
                    ctxOut41 = ctx.out;
                    if ((@:privateAccess ctxOut41.size) < (@:privateAccess ctxOut41.pos) + 4) {
                        (@:privateAccess ctxOut41.__expand(0));
                    }
                    if ((@:privateAccess ctxOut41.pos) & 3 == 0) {
                        (@:privateAccess ctxOut41.b).setF32((@:privateAccess ctxOut41.pos), spd);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, spd);
                        ((@:privateAccess ctxOut41.b)).blit((@:privateAccess ctxOut41.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess ctxOut41.pos += 4;
                    var465 = (loop ? 1 : 0);
                    ctxOut42 = ctx.out;
                    if ((@:privateAccess ctxOut42.pos) == (@:privateAccess ctxOut42.size)) {
                        (@:privateAccess ctxOut42.__expand(0));
                    }
                    b35 = (@:privateAccess ctxOut42.b);
                    pos35 = (@:privateAccess ctxOut42.pos);
                    @:privateAccess ctxOut42.pos = pos35 + 1;
                    b35[pos35] = var465;
                    var474 = (stopLastFrame ? 1 : 0);
                    ctxOut43 = ctx.out;
                    if ((@:privateAccess ctxOut43.pos) == (@:privateAccess ctxOut43.size)) {
                        (@:privateAccess ctxOut43.__expand(0));
                    }
                    b36 = (@:privateAccess ctxOut43.b);
                    pos36 = (@:privateAccess ctxOut43.pos);
                    @:privateAccess ctxOut43.pos = pos36 + 1;
                    b36[pos36] = var474;
                case LE_DisableCdbLine:
                    ctxOut44 = ctx.out;
                    if ((@:privateAccess ctxOut44.pos) == (@:privateAccess ctxOut44.size)) {
                        (@:privateAccess ctxOut44.__expand(0));
                    }
                    b37 = (@:privateAccess ctxOut44.b);
                    pos37 = (@:privateAccess ctxOut44.pos);
                    @:privateAccess ctxOut44.pos = pos37 + 1;
                    b37[pos37] = 10;
                case LE_DestroyExaminable:
                    ctxOut45 = ctx.out;
                    if ((@:privateAccess ctxOut45.pos) == (@:privateAccess ctxOut45.size)) {
                        (@:privateAccess ctxOut45.__expand(0));
                    }
                    b38 = (@:privateAccess ctxOut45.b);
                    pos38 = (@:privateAccess ctxOut45.pos);
                    @:privateAccess ctxOut45.pos = pos38 + 1;
                    b38[pos38] = 11;
                case LE_Pause(sec):
                    ctxOut46 = ctx.out;
                    if ((@:privateAccess ctxOut46.pos) == (@:privateAccess ctxOut46.size)) {
                        (@:privateAccess ctxOut46.__expand(0));
                    }
                    b39 = (@:privateAccess ctxOut46.b);
                    pos39 = (@:privateAccess ctxOut46.pos);
                    @:privateAccess ctxOut46.pos = pos39 + 1;
                    b39[pos39] = 12;
                    ctxOut47 = ctx.out;
                    if ((@:privateAccess ctxOut47.size) < (@:privateAccess ctxOut47.pos) + 4) {
                        (@:privateAccess ctxOut47.__expand(0));
                    }
                    if ((@:privateAccess ctxOut47.pos) & 3 == 0) {
                        (@:privateAccess ctxOut47.b).setF32((@:privateAccess ctxOut47.pos), sec);
                    } else {
                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer2.setF32(0, sec);
                        ((@:privateAccess ctxOut47.b)).blit((@:privateAccess ctxOut47.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess ctxOut47.pos += 4;
                case LE_CustomLoreEvent(enumParam604):
                    id = enumParam604;
                    ctxOut48 = ctx.out;
                    if ((@:privateAccess ctxOut48.pos) == (@:privateAccess ctxOut48.size)) {
                        (@:privateAccess ctxOut48.__expand(0));
                    }
                    b40 = (@:privateAccess ctxOut48.b);
                    pos40 = (@:privateAccess ctxOut48.pos);
                    @:privateAccess ctxOut48.pos = pos40 + 1;
                    b40[pos40] = 13;
                    if (id == null) {
                        ctxOut49 = ctx.out;
                        if ((@:privateAccess ctxOut49.pos) == (@:privateAccess ctxOut49.size)) {
                            (@:privateAccess ctxOut49.__expand(0));
                        }
                        b41 = (@:privateAccess ctxOut49.b);
                        pos41 = (@:privateAccess ctxOut49.pos);
                        @:privateAccess ctxOut49.pos = pos41 + 1;
                        b41[pos41] = 0;
                    } else {
                        ofString7 = haxe.io.Bytes.ofString(id, null);
                        var558 = ofString7.length + 1;
                        if (var558 >= 0 && var558 < 128) {
                            ctxOut50 = ctx.out;
                            if ((@:privateAccess ctxOut50.pos) == (@:privateAccess ctxOut50.size)) {
                                (@:privateAccess ctxOut50.__expand(0));
                            }
                            b42 = (@:privateAccess ctxOut50.b);
                            pos42 = (@:privateAccess ctxOut50.pos);
                            @:privateAccess ctxOut50.pos = pos42 + 1;
                            b42[pos42] = var558;
                        } else {
                            ctxOut51 = ctx.out;
                            if ((@:privateAccess ctxOut51.pos) == (@:privateAccess ctxOut51.size)) {
                                (@:privateAccess ctxOut51.__expand(0));
                            }
                            b43 = (@:privateAccess ctxOut51.b);
                            pos43 = (@:privateAccess ctxOut51.pos);
                            @:privateAccess ctxOut51.pos = pos43 + 1;
                            b43[pos43] = 128;
                            ctxOut52 = ctx.out;
                            if ((@:privateAccess ctxOut52.size) < (@:privateAccess ctxOut52.pos) + 4) {
                                (@:privateAccess ctxOut52.__expand(0));
                            }
                            (@:privateAccess ctxOut52.b).setI32((@:privateAccess ctxOut52.pos), var558);
                            @:privateAccess ctxOut52.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                    }
            }
        }
    }
}

class Level_MerchantType {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_MerchantType {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return Pkg_level_MerchantType.Mini;
            case 2:
                return Pkg_level_MerchantType.Actives;
            case 3:
                return Pkg_level_MerchantType.Heals;
            case 4:
                return Pkg_level_MerchantType.Weapons;
            case 5:
                return Pkg_level_MerchantType.Talismans;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_MerchantType): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Mini:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Actives:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Heals:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Weapons:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case Talismans:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
            }
        }
    }
}

class Level_RoomLinkType {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_RoomLinkType {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return Pkg_level_RoomLinkType.Enter;
            case 2:
                return Pkg_level_RoomLinkType.Exit;
            case 3:
                return Pkg_level_RoomLinkType.EnterOrExit;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_RoomLinkType): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Enter:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Exit:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case EnterOrExit:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
            }
        }
    }
}

class Level_RoomLoot {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_RoomLoot {
        var _cx: Int;
        var _cy: Int;
        var _i: tool.InventItem;
        var v0: String;
        var _k: String;
        var _items: Array<tool.InventItem>;
        var var151: Int;
        var e0: tool.InventItem;
        var _examinableId: String;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var32: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                _cx = ctxInput2.get(ctxInPos2);
                if (_cx == 128) {
                    _cx = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var13: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                _cy = ctxInput3.get(ctxInPos3);
                if (_cy == 128) {
                    _cy = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                var var15: Int = ctxInPos4;
                ctx.inPos = ctxInPos4 + 1;
                var _value: Int = ctxInput4.get(ctxInPos4);
                if (_value == 128) {
                    _value = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return Pkg_level_RoomLoot.GoldNugget(_cx, _cy, _value);
            case 2:
                var ctxInput5: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var61: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                _cx = ctxInput5.get(ctxInPos5);
                if (_cx == 128) {
                    _cx = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput6: haxe.io.Bytes = ctx.input;
                var ctxInPos6: Int = ctx.inPos;
                var var72: Int = ctxInPos6;
                ctx.inPos = ctxInPos6 + 1;
                _cy = ctxInput6.get(ctxInPos6);
                if (_cy == 128) {
                    _cy = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var ctxInput7: haxe.io.Bytes = ctx.input;
                var ctxInPos7: Int = ctx.inPos;
                ctx.inPos = ctxInPos7 + 1;
                var _onAltar: Bool = ctxInput7.get(ctxInPos7) != 0;
                return Pkg_level_RoomLoot.FreeItem(_cx, _cy, _i, _onAltar);
            case 3:
                var ctxInput8: haxe.io.Bytes = ctx.input;
                var ctxInPos8: Int = ctx.inPos;
                var var91: Int = ctxInPos8;
                ctx.inPos = ctxInPos8 + 1;
                _cx = ctxInput8.get(ctxInPos8);
                if (_cx == 128) {
                    _cx = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput9: haxe.io.Bytes = ctx.input;
                var ctxInPos9: Int = ctx.inPos;
                var var102: Int = ctxInPos9;
                ctx.inPos = ctxInPos9 + 1;
                _cy = ctxInput9.get(ctxInPos9);
                if (_cy == 128) {
                    _cy = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput10: haxe.io.Bytes = ctx.input;
                var ctxInPos10: Int = ctx.inPos;
                var var113: Int = ctxInPos10;
                ctx.inPos = ctxInPos10 + 1;
                var var115: Int = ctxInput10.get(ctxInPos10);
                if (var115 == 128) {
                    var115 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var115 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var115 - 1, null);
                    _k = v0;
                    ctx.inPos += var115 - 1;
                }
                var _altReward: tool.InventItem = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                return Pkg_level_RoomLoot.FreeBlueprint(_cx, _cy, v0, _altReward);
            case 4:
                var ctxInput11: haxe.io.Bytes = ctx.input;
                var ctxInPos11: Int = ctx.inPos;
                var var136: Int = ctxInPos11;
                ctx.inPos = ctxInPos11 + 1;
                var var138: Int = ctxInput11.get(ctxInPos11);
                if (var138 == 128) {
                    var138 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var138 == 0) {
                    _items = null;
                } else {
                    _items = ([] : Array<tool.InventItem>);
                    var151 = var138 - 1;
                    for (var152 in 0...var151) {
                        e0 = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                        _items[var152] = e0;
                    }
                }
                var ctxInput12: haxe.io.Bytes = ctx.input;
                var ctxInPos12: Int = ctx.inPos;
                ctx.inPos = ctxInPos12 + 1;
                var _trapped: Bool = ctxInput12.get(ctxInPos12) != 0;
                return Pkg_level_RoomLoot.Chest(_items, _trapped);
            case 5:
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                return Pkg_level_RoomLoot.LoreEventGlobalDrop(_i);
            case 6:
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var ctxInput13: haxe.io.Bytes = ctx.input;
                var ctxInPos13: Int = ctx.inPos;
                var var177: Int = ctxInPos13;
                ctx.inPos = ctxInPos13 + 1;
                var var179: Int = ctxInput13.get(ctxInPos13);
                if (var179 == 128) {
                    var179 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var179 == 0) {
                    _examinableId = null;
                } else {
                    _examinableId = ctx.input.getString(ctx.inPos, var179 - 1, null);
                    ctx.inPos += var179 - 1;
                }
                return Pkg_level_RoomLoot.LoreEventExaminableDrop(_i, _examinableId);
            case 7:
                var ctxInput14: haxe.io.Bytes = ctx.input;
                var ctxInPos14: Int = ctx.inPos;
                var var198: Int = ctxInPos14;
                ctx.inPos = ctxInPos14 + 1;
                _cx = ctxInput14.get(ctxInPos14);
                if (_cx == 128) {
                    _cx = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput15: haxe.io.Bytes = ctx.input;
                var ctxInPos15: Int = ctx.inPos;
                var var209: Int = ctxInPos15;
                ctx.inPos = ctxInPos15 + 1;
                _cy = ctxInput15.get(ctxInPos15);
                if (_cy == 128) {
                    _cy = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput16: haxe.io.Bytes = ctx.input;
                var ctxInPos16: Int = ctx.inPos;
                var var220: Int = ctxInPos16;
                ctx.inPos = ctxInPos16 + 1;
                var _dir: Int = ctxInput16.get(ctxInPos16);
                if (_dir == 128) {
                    _dir = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                return Pkg_level_RoomLoot.HiddenBlock(_cx, _cy, _dir, _i);
            case 8:
                var ctxInput17: haxe.io.Bytes = ctx.input;
                var ctxInPos17: Int = ctx.inPos;
                var var236: Int = ctxInPos17;
                ctx.inPos = ctxInPos17 + 1;
                var _n: Int = ctxInput17.get(ctxInPos17);
                if (_n == 128) {
                    _n = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return Pkg_level_RoomLoot.Cells(_n);
            case 9:
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var ctxInput18: haxe.io.Bytes = ctx.input;
                var ctxInPos18: Int = ctx.inPos;
                var var252: Int = ctxInPos18;
                ctx.inPos = ctxInPos18 + 1;
                _cx = ctxInput18.get(ctxInPos18);
                if (_cx == 128) {
                    _cx = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput19: haxe.io.Bytes = ctx.input;
                var ctxInPos19: Int = ctx.inPos;
                var var263: Int = ctxInPos19;
                ctx.inPos = ctxInPos19 + 1;
                _cy = ctxInput19.get(ctxInPos19);
                if (_cy == 128) {
                    _cy = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return Pkg_level_RoomLoot.LegendaryAltar(_i, _cx, _cy);
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_RoomLoot): Void {
        var cy: Int;
        var cx: Int;
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var ctxOut6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var ctxOut9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var i: tool.InventItem;
        var ctxOut12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var ctxOut16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var var190: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var ctxOut24: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var ctxOut27: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ofString2: haxe.io.Bytes;
        var var279: Int;
        var ctxOut28: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut30: haxe.io.BytesBuffer;
        var ctxOut31: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var var335: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var var366: Int;
        var var12: tool.InventItem;
        var var370: Int;
        var ctxOut36: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ctxOut38: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var ctxOut39: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ofString3: haxe.io.Bytes;
        var var412: Int;
        var ctxOut40: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ctxOut41: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ctxOut42: haxe.io.BytesBuffer;
        var ctxOut43: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut44: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ctxOut45: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var ctxOut46: haxe.io.BytesBuffer;
        var ctxOut47: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var ctxOut48: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ctxOut49: haxe.io.BytesBuffer;
        var ctxOut50: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var ctxOut51: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var ctxOut52: haxe.io.BytesBuffer;
        var ctxOut53: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var ctxOut54: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var ctxOut55: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var ctxOut56: haxe.io.BytesBuffer;
        var ctxOut57: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var ctxOut58: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var ctxOut59: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var ctxOut60: haxe.io.BytesBuffer;
        var ctxOut61: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var ctxOut62: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var ctxOut63: haxe.io.BytesBuffer;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case GoldNugget(enumParam667, enumParam666, value):
                    cy = enumParam666;
                    cx = enumParam667;
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                    if (cx >= 0 && cx < 128) {
                        ctxOut3 = ctx.out;
                        if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                            (@:privateAccess ctxOut3.__expand(0));
                        }
                        b4 = (@:privateAccess ctxOut3.b);
                        pos4 = (@:privateAccess ctxOut3.pos);
                        @:privateAccess ctxOut3.pos = pos4 + 1;
                        b4[pos4] = cx;
                    } else {
                        ctxOut4 = ctx.out;
                        if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                            (@:privateAccess ctxOut4.__expand(0));
                        }
                        b5 = (@:privateAccess ctxOut4.b);
                        pos5 = (@:privateAccess ctxOut4.pos);
                        @:privateAccess ctxOut4.pos = pos5 + 1;
                        b5[pos5] = 128;
                        ctxOut5 = ctx.out;
                        if ((@:privateAccess ctxOut5.size) < (@:privateAccess ctxOut5.pos) + 4) {
                            (@:privateAccess ctxOut5.__expand(0));
                        }
                        (@:privateAccess ctxOut5.b).setI32((@:privateAccess ctxOut5.pos), cx);
                        @:privateAccess ctxOut5.pos += 4;
                    }
                    if (cy >= 0 && cy < 128) {
                        ctxOut6 = ctx.out;
                        if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                            (@:privateAccess ctxOut6.__expand(0));
                        }
                        b6 = (@:privateAccess ctxOut6.b);
                        pos6 = (@:privateAccess ctxOut6.pos);
                        @:privateAccess ctxOut6.pos = pos6 + 1;
                        b6[pos6] = cy;
                    } else {
                        ctxOut7 = ctx.out;
                        if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                            (@:privateAccess ctxOut7.__expand(0));
                        }
                        b7 = (@:privateAccess ctxOut7.b);
                        pos7 = (@:privateAccess ctxOut7.pos);
                        @:privateAccess ctxOut7.pos = pos7 + 1;
                        b7[pos7] = 128;
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.size) < (@:privateAccess ctxOut8.pos) + 4) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        (@:privateAccess ctxOut8.b).setI32((@:privateAccess ctxOut8.pos), cy);
                        @:privateAccess ctxOut8.pos += 4;
                    }
                    if (value >= 0 && value < 128) {
                        ctxOut9 = ctx.out;
                        if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                            (@:privateAccess ctxOut9.__expand(0));
                        }
                        b8 = (@:privateAccess ctxOut9.b);
                        pos8 = (@:privateAccess ctxOut9.pos);
                        @:privateAccess ctxOut9.pos = pos8 + 1;
                        b8[pos8] = value;
                    } else {
                        ctxOut10 = ctx.out;
                        if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                            (@:privateAccess ctxOut10.__expand(0));
                        }
                        b9 = (@:privateAccess ctxOut10.b);
                        pos9 = (@:privateAccess ctxOut10.pos);
                        @:privateAccess ctxOut10.pos = pos9 + 1;
                        b9[pos9] = 128;
                        ctxOut11 = ctx.out;
                        if ((@:privateAccess ctxOut11.size) < (@:privateAccess ctxOut11.pos) + 4) {
                            (@:privateAccess ctxOut11.__expand(0));
                        }
                        (@:privateAccess ctxOut11.b).setI32((@:privateAccess ctxOut11.pos), value);
                        @:privateAccess ctxOut11.pos += 4;
                    }
                case FreeItem(enumParam670, enumParam669, enumParam668, onAltar):
                    i = enumParam668;
                    cy = enumParam669;
                    cx = enumParam670;
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut12.b);
                    pos10 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos10 + 1;
                    b10[pos10] = 2;
                    if (cx >= 0 && cx < 128) {
                        ctxOut13 = ctx.out;
                        if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                            (@:privateAccess ctxOut13.__expand(0));
                        }
                        b11 = (@:privateAccess ctxOut13.b);
                        pos11 = (@:privateAccess ctxOut13.pos);
                        @:privateAccess ctxOut13.pos = pos11 + 1;
                        b11[pos11] = cx;
                    } else {
                        ctxOut14 = ctx.out;
                        if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                            (@:privateAccess ctxOut14.__expand(0));
                        }
                        b12 = (@:privateAccess ctxOut14.b);
                        pos12 = (@:privateAccess ctxOut14.pos);
                        @:privateAccess ctxOut14.pos = pos12 + 1;
                        b12[pos12] = 128;
                        ctxOut15 = ctx.out;
                        if ((@:privateAccess ctxOut15.size) < (@:privateAccess ctxOut15.pos) + 4) {
                            (@:privateAccess ctxOut15.__expand(0));
                        }
                        (@:privateAccess ctxOut15.b).setI32((@:privateAccess ctxOut15.pos), cx);
                        @:privateAccess ctxOut15.pos += 4;
                    }
                    if (cy >= 0 && cy < 128) {
                        ctxOut16 = ctx.out;
                        if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                            (@:privateAccess ctxOut16.__expand(0));
                        }
                        b13 = (@:privateAccess ctxOut16.b);
                        pos13 = (@:privateAccess ctxOut16.pos);
                        @:privateAccess ctxOut16.pos = pos13 + 1;
                        b13[pos13] = cy;
                    } else {
                        ctxOut17 = ctx.out;
                        if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                            (@:privateAccess ctxOut17.__expand(0));
                        }
                        b14 = (@:privateAccess ctxOut17.b);
                        pos14 = (@:privateAccess ctxOut17.pos);
                        @:privateAccess ctxOut17.pos = pos14 + 1;
                        b14[pos14] = 128;
                        ctxOut18 = ctx.out;
                        if ((@:privateAccess ctxOut18.size) < (@:privateAccess ctxOut18.pos) + 4) {
                            (@:privateAccess ctxOut18.__expand(0));
                        }
                        (@:privateAccess ctxOut18.b).setI32((@:privateAccess ctxOut18.pos), cy);
                        @:privateAccess ctxOut18.pos += 4;
                    }
                    ctx.addKnownRef(i);
                    var190 = (onAltar ? 1 : 0);
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut19.b);
                    pos15 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos15 + 1;
                    b15[pos15] = var190;
                case FreeBlueprint(enumParam672, enumParam671, k, altReward):
                    cy = enumParam671;
                    cx = enumParam672;
                    ctxOut20 = ctx.out;
                    if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                        (@:privateAccess ctxOut20.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut20.b);
                    pos16 = (@:privateAccess ctxOut20.pos);
                    @:privateAccess ctxOut20.pos = pos16 + 1;
                    b16[pos16] = 3;
                    if (cx >= 0 && cx < 128) {
                        ctxOut21 = ctx.out;
                        if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                            (@:privateAccess ctxOut21.__expand(0));
                        }
                        b17 = (@:privateAccess ctxOut21.b);
                        pos17 = (@:privateAccess ctxOut21.pos);
                        @:privateAccess ctxOut21.pos = pos17 + 1;
                        b17[pos17] = cx;
                    } else {
                        ctxOut22 = ctx.out;
                        if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                            (@:privateAccess ctxOut22.__expand(0));
                        }
                        b18 = (@:privateAccess ctxOut22.b);
                        pos18 = (@:privateAccess ctxOut22.pos);
                        @:privateAccess ctxOut22.pos = pos18 + 1;
                        b18[pos18] = 128;
                        ctxOut23 = ctx.out;
                        if ((@:privateAccess ctxOut23.size) < (@:privateAccess ctxOut23.pos) + 4) {
                            (@:privateAccess ctxOut23.__expand(0));
                        }
                        (@:privateAccess ctxOut23.b).setI32((@:privateAccess ctxOut23.pos), cx);
                        @:privateAccess ctxOut23.pos += 4;
                    }
                    if (cy >= 0 && cy < 128) {
                        ctxOut24 = ctx.out;
                        if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                            (@:privateAccess ctxOut24.__expand(0));
                        }
                        b19 = (@:privateAccess ctxOut24.b);
                        pos19 = (@:privateAccess ctxOut24.pos);
                        @:privateAccess ctxOut24.pos = pos19 + 1;
                        b19[pos19] = cy;
                    } else {
                        ctxOut25 = ctx.out;
                        if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                            (@:privateAccess ctxOut25.__expand(0));
                        }
                        b20 = (@:privateAccess ctxOut25.b);
                        pos20 = (@:privateAccess ctxOut25.pos);
                        @:privateAccess ctxOut25.pos = pos20 + 1;
                        b20[pos20] = 128;
                        ctxOut26 = ctx.out;
                        if ((@:privateAccess ctxOut26.size) < (@:privateAccess ctxOut26.pos) + 4) {
                            (@:privateAccess ctxOut26.__expand(0));
                        }
                        (@:privateAccess ctxOut26.b).setI32((@:privateAccess ctxOut26.pos), cy);
                        @:privateAccess ctxOut26.pos += 4;
                    }
                    if (k == null) {
                        ctxOut27 = ctx.out;
                        if ((@:privateAccess ctxOut27.pos) == (@:privateAccess ctxOut27.size)) {
                            (@:privateAccess ctxOut27.__expand(0));
                        }
                        b21 = (@:privateAccess ctxOut27.b);
                        pos21 = (@:privateAccess ctxOut27.pos);
                        @:privateAccess ctxOut27.pos = pos21 + 1;
                        b21[pos21] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(k, null);
                        var279 = ofString2.length + 1;
                        if (var279 >= 0 && var279 < 128) {
                            ctxOut28 = ctx.out;
                            if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                                (@:privateAccess ctxOut28.__expand(0));
                            }
                            b22 = (@:privateAccess ctxOut28.b);
                            pos22 = (@:privateAccess ctxOut28.pos);
                            @:privateAccess ctxOut28.pos = pos22 + 1;
                            b22[pos22] = var279;
                        } else {
                            ctxOut29 = ctx.out;
                            if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                                (@:privateAccess ctxOut29.__expand(0));
                            }
                            b23 = (@:privateAccess ctxOut29.b);
                            pos23 = (@:privateAccess ctxOut29.pos);
                            @:privateAccess ctxOut29.pos = pos23 + 1;
                            b23[pos23] = 128;
                            ctxOut30 = ctx.out;
                            if ((@:privateAccess ctxOut30.size) < (@:privateAccess ctxOut30.pos) + 4) {
                                (@:privateAccess ctxOut30.__expand(0));
                            }
                            (@:privateAccess ctxOut30.b).setI32((@:privateAccess ctxOut30.pos), var279);
                            @:privateAccess ctxOut30.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                    ctx.addKnownRef(altReward);
                case Chest(items, trapped):
                    ctxOut31 = ctx.out;
                    if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                        (@:privateAccess ctxOut31.__expand(0));
                    }
                    b24 = (@:privateAccess ctxOut31.b);
                    pos24 = (@:privateAccess ctxOut31.pos);
                    @:privateAccess ctxOut31.pos = pos24 + 1;
                    b24[pos24] = 4;
                    if (items == null) {
                        ctxOut32 = ctx.out;
                        if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                            (@:privateAccess ctxOut32.__expand(0));
                        }
                        b25 = (@:privateAccess ctxOut32.b);
                        pos25 = (@:privateAccess ctxOut32.pos);
                        @:privateAccess ctxOut32.pos = pos25 + 1;
                        b25[pos25] = 0;
                    } else {
                        var335 = items.length + 1;
                        if (var335 >= 0 && var335 < 128) {
                            ctxOut33 = ctx.out;
                            if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                                (@:privateAccess ctxOut33.__expand(0));
                            }
                            b26 = (@:privateAccess ctxOut33.b);
                            pos26 = (@:privateAccess ctxOut33.pos);
                            @:privateAccess ctxOut33.pos = pos26 + 1;
                            b26[pos26] = var335;
                        } else {
                            ctxOut34 = ctx.out;
                            if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                                (@:privateAccess ctxOut34.__expand(0));
                            }
                            b27 = (@:privateAccess ctxOut34.b);
                            pos27 = (@:privateAccess ctxOut34.pos);
                            @:privateAccess ctxOut34.pos = pos27 + 1;
                            b27[pos27] = 128;
                            ctxOut35 = ctx.out;
                            if ((@:privateAccess ctxOut35.size) < (@:privateAccess ctxOut35.pos) + 4) {
                                (@:privateAccess ctxOut35.__expand(0));
                            }
                            (@:privateAccess ctxOut35.b).setI32((@:privateAccess ctxOut35.pos), var335);
                            @:privateAccess ctxOut35.pos += 4;
                        }
                        var366 = 0;
                        while (true) {
                            if (var366 >= items.length) {
                                break;
                            }
                            var12 = items[var366];
                            var366++;
                            ctx.addKnownRef(var12);
                        }
                    }
                    var370 = (trapped ? 1 : 0);
                    ctxOut36 = ctx.out;
                    if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                        (@:privateAccess ctxOut36.__expand(0));
                    }
                    b28 = (@:privateAccess ctxOut36.b);
                    pos28 = (@:privateAccess ctxOut36.pos);
                    @:privateAccess ctxOut36.pos = pos28 + 1;
                    b28[pos28] = var370;
                case LoreEventGlobalDrop(enumParam673):
                    i = enumParam673;
                    ctxOut37 = ctx.out;
                    if ((@:privateAccess ctxOut37.pos) == (@:privateAccess ctxOut37.size)) {
                        (@:privateAccess ctxOut37.__expand(0));
                    }
                    b29 = (@:privateAccess ctxOut37.b);
                    pos29 = (@:privateAccess ctxOut37.pos);
                    @:privateAccess ctxOut37.pos = pos29 + 1;
                    b29[pos29] = 5;
                    ctx.addKnownRef(i);
                case LoreEventExaminableDrop(enumParam674, examinableId):
                    i = enumParam674;
                    ctxOut38 = ctx.out;
                    if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                        (@:privateAccess ctxOut38.__expand(0));
                    }
                    b30 = (@:privateAccess ctxOut38.b);
                    pos30 = (@:privateAccess ctxOut38.pos);
                    @:privateAccess ctxOut38.pos = pos30 + 1;
                    b30[pos30] = 6;
                    ctx.addKnownRef(i);
                    if (examinableId == null) {
                        ctxOut39 = ctx.out;
                        if ((@:privateAccess ctxOut39.pos) == (@:privateAccess ctxOut39.size)) {
                            (@:privateAccess ctxOut39.__expand(0));
                        }
                        b31 = (@:privateAccess ctxOut39.b);
                        pos31 = (@:privateAccess ctxOut39.pos);
                        @:privateAccess ctxOut39.pos = pos31 + 1;
                        b31[pos31] = 0;
                    } else {
                        ofString3 = haxe.io.Bytes.ofString(examinableId, null);
                        var412 = ofString3.length + 1;
                        if (var412 >= 0 && var412 < 128) {
                            ctxOut40 = ctx.out;
                            if ((@:privateAccess ctxOut40.pos) == (@:privateAccess ctxOut40.size)) {
                                (@:privateAccess ctxOut40.__expand(0));
                            }
                            b32 = (@:privateAccess ctxOut40.b);
                            pos32 = (@:privateAccess ctxOut40.pos);
                            @:privateAccess ctxOut40.pos = pos32 + 1;
                            b32[pos32] = var412;
                        } else {
                            ctxOut41 = ctx.out;
                            if ((@:privateAccess ctxOut41.pos) == (@:privateAccess ctxOut41.size)) {
                                (@:privateAccess ctxOut41.__expand(0));
                            }
                            b33 = (@:privateAccess ctxOut41.b);
                            pos33 = (@:privateAccess ctxOut41.pos);
                            @:privateAccess ctxOut41.pos = pos33 + 1;
                            b33[pos33] = 128;
                            ctxOut42 = ctx.out;
                            if ((@:privateAccess ctxOut42.size) < (@:privateAccess ctxOut42.pos) + 4) {
                                (@:privateAccess ctxOut42.__expand(0));
                            }
                            (@:privateAccess ctxOut42.b).setI32((@:privateAccess ctxOut42.pos), var412);
                            @:privateAccess ctxOut42.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                    }
                case HiddenBlock(enumParam677, enumParam676, dir, enumParam675):
                    i = enumParam675;
                    cy = enumParam676;
                    cx = enumParam677;
                    ctxOut43 = ctx.out;
                    if ((@:privateAccess ctxOut43.pos) == (@:privateAccess ctxOut43.size)) {
                        (@:privateAccess ctxOut43.__expand(0));
                    }
                    b34 = (@:privateAccess ctxOut43.b);
                    pos34 = (@:privateAccess ctxOut43.pos);
                    @:privateAccess ctxOut43.pos = pos34 + 1;
                    b34[pos34] = 7;
                    if (cx >= 0 && cx < 128) {
                        ctxOut44 = ctx.out;
                        if ((@:privateAccess ctxOut44.pos) == (@:privateAccess ctxOut44.size)) {
                            (@:privateAccess ctxOut44.__expand(0));
                        }
                        b35 = (@:privateAccess ctxOut44.b);
                        pos35 = (@:privateAccess ctxOut44.pos);
                        @:privateAccess ctxOut44.pos = pos35 + 1;
                        b35[pos35] = cx;
                    } else {
                        ctxOut45 = ctx.out;
                        if ((@:privateAccess ctxOut45.pos) == (@:privateAccess ctxOut45.size)) {
                            (@:privateAccess ctxOut45.__expand(0));
                        }
                        b36 = (@:privateAccess ctxOut45.b);
                        pos36 = (@:privateAccess ctxOut45.pos);
                        @:privateAccess ctxOut45.pos = pos36 + 1;
                        b36[pos36] = 128;
                        ctxOut46 = ctx.out;
                        if ((@:privateAccess ctxOut46.size) < (@:privateAccess ctxOut46.pos) + 4) {
                            (@:privateAccess ctxOut46.__expand(0));
                        }
                        (@:privateAccess ctxOut46.b).setI32((@:privateAccess ctxOut46.pos), cx);
                        @:privateAccess ctxOut46.pos += 4;
                    }
                    if (cy >= 0 && cy < 128) {
                        ctxOut47 = ctx.out;
                        if ((@:privateAccess ctxOut47.pos) == (@:privateAccess ctxOut47.size)) {
                            (@:privateAccess ctxOut47.__expand(0));
                        }
                        b37 = (@:privateAccess ctxOut47.b);
                        pos37 = (@:privateAccess ctxOut47.pos);
                        @:privateAccess ctxOut47.pos = pos37 + 1;
                        b37[pos37] = cy;
                    } else {
                        ctxOut48 = ctx.out;
                        if ((@:privateAccess ctxOut48.pos) == (@:privateAccess ctxOut48.size)) {
                            (@:privateAccess ctxOut48.__expand(0));
                        }
                        b38 = (@:privateAccess ctxOut48.b);
                        pos38 = (@:privateAccess ctxOut48.pos);
                        @:privateAccess ctxOut48.pos = pos38 + 1;
                        b38[pos38] = 128;
                        ctxOut49 = ctx.out;
                        if ((@:privateAccess ctxOut49.size) < (@:privateAccess ctxOut49.pos) + 4) {
                            (@:privateAccess ctxOut49.__expand(0));
                        }
                        (@:privateAccess ctxOut49.b).setI32((@:privateAccess ctxOut49.pos), cy);
                        @:privateAccess ctxOut49.pos += 4;
                    }
                    if (dir >= 0 && dir < 128) {
                        ctxOut50 = ctx.out;
                        if ((@:privateAccess ctxOut50.pos) == (@:privateAccess ctxOut50.size)) {
                            (@:privateAccess ctxOut50.__expand(0));
                        }
                        b39 = (@:privateAccess ctxOut50.b);
                        pos39 = (@:privateAccess ctxOut50.pos);
                        @:privateAccess ctxOut50.pos = pos39 + 1;
                        b39[pos39] = dir;
                    } else {
                        ctxOut51 = ctx.out;
                        if ((@:privateAccess ctxOut51.pos) == (@:privateAccess ctxOut51.size)) {
                            (@:privateAccess ctxOut51.__expand(0));
                        }
                        b40 = (@:privateAccess ctxOut51.b);
                        pos40 = (@:privateAccess ctxOut51.pos);
                        @:privateAccess ctxOut51.pos = pos40 + 1;
                        b40[pos40] = 128;
                        ctxOut52 = ctx.out;
                        if ((@:privateAccess ctxOut52.size) < (@:privateAccess ctxOut52.pos) + 4) {
                            (@:privateAccess ctxOut52.__expand(0));
                        }
                        (@:privateAccess ctxOut52.b).setI32((@:privateAccess ctxOut52.pos), dir);
                        @:privateAccess ctxOut52.pos += 4;
                    }
                    ctx.addKnownRef(i);
                case Cells(n):
                    ctxOut53 = ctx.out;
                    if ((@:privateAccess ctxOut53.pos) == (@:privateAccess ctxOut53.size)) {
                        (@:privateAccess ctxOut53.__expand(0));
                    }
                    b41 = (@:privateAccess ctxOut53.b);
                    pos41 = (@:privateAccess ctxOut53.pos);
                    @:privateAccess ctxOut53.pos = pos41 + 1;
                    b41[pos41] = 8;
                    if (n >= 0 && n < 128) {
                        ctxOut54 = ctx.out;
                        if ((@:privateAccess ctxOut54.pos) == (@:privateAccess ctxOut54.size)) {
                            (@:privateAccess ctxOut54.__expand(0));
                        }
                        b42 = (@:privateAccess ctxOut54.b);
                        pos42 = (@:privateAccess ctxOut54.pos);
                        @:privateAccess ctxOut54.pos = pos42 + 1;
                        b42[pos42] = n;
                    } else {
                        ctxOut55 = ctx.out;
                        if ((@:privateAccess ctxOut55.pos) == (@:privateAccess ctxOut55.size)) {
                            (@:privateAccess ctxOut55.__expand(0));
                        }
                        b43 = (@:privateAccess ctxOut55.b);
                        pos43 = (@:privateAccess ctxOut55.pos);
                        @:privateAccess ctxOut55.pos = pos43 + 1;
                        b43[pos43] = 128;
                        ctxOut56 = ctx.out;
                        if ((@:privateAccess ctxOut56.size) < (@:privateAccess ctxOut56.pos) + 4) {
                            (@:privateAccess ctxOut56.__expand(0));
                        }
                        (@:privateAccess ctxOut56.b).setI32((@:privateAccess ctxOut56.pos), n);
                        @:privateAccess ctxOut56.pos += 4;
                    }
                case LegendaryAltar(enumParam680, enumParam679, enumParam678):
                    cy = enumParam678;
                    cx = enumParam679;
                    i = enumParam680;
                    ctxOut57 = ctx.out;
                    if ((@:privateAccess ctxOut57.pos) == (@:privateAccess ctxOut57.size)) {
                        (@:privateAccess ctxOut57.__expand(0));
                    }
                    b44 = (@:privateAccess ctxOut57.b);
                    pos44 = (@:privateAccess ctxOut57.pos);
                    @:privateAccess ctxOut57.pos = pos44 + 1;
                    b44[pos44] = 9;
                    ctx.addKnownRef(i);
                    if (cx >= 0 && cx < 128) {
                        ctxOut58 = ctx.out;
                        if ((@:privateAccess ctxOut58.pos) == (@:privateAccess ctxOut58.size)) {
                            (@:privateAccess ctxOut58.__expand(0));
                        }
                        b45 = (@:privateAccess ctxOut58.b);
                        pos45 = (@:privateAccess ctxOut58.pos);
                        @:privateAccess ctxOut58.pos = pos45 + 1;
                        b45[pos45] = cx;
                    } else {
                        ctxOut59 = ctx.out;
                        if ((@:privateAccess ctxOut59.pos) == (@:privateAccess ctxOut59.size)) {
                            (@:privateAccess ctxOut59.__expand(0));
                        }
                        b46 = (@:privateAccess ctxOut59.b);
                        pos46 = (@:privateAccess ctxOut59.pos);
                        @:privateAccess ctxOut59.pos = pos46 + 1;
                        b46[pos46] = 128;
                        ctxOut60 = ctx.out;
                        if ((@:privateAccess ctxOut60.size) < (@:privateAccess ctxOut60.pos) + 4) {
                            (@:privateAccess ctxOut60.__expand(0));
                        }
                        (@:privateAccess ctxOut60.b).setI32((@:privateAccess ctxOut60.pos), cx);
                        @:privateAccess ctxOut60.pos += 4;
                    }
                    if (cy >= 0 && cy < 128) {
                        ctxOut61 = ctx.out;
                        if ((@:privateAccess ctxOut61.pos) == (@:privateAccess ctxOut61.size)) {
                            (@:privateAccess ctxOut61.__expand(0));
                        }
                        b47 = (@:privateAccess ctxOut61.b);
                        pos47 = (@:privateAccess ctxOut61.pos);
                        @:privateAccess ctxOut61.pos = pos47 + 1;
                        b47[pos47] = cy;
                    } else {
                        ctxOut62 = ctx.out;
                        if ((@:privateAccess ctxOut62.pos) == (@:privateAccess ctxOut62.size)) {
                            (@:privateAccess ctxOut62.__expand(0));
                        }
                        b48 = (@:privateAccess ctxOut62.b);
                        pos48 = (@:privateAccess ctxOut62.pos);
                        @:privateAccess ctxOut62.pos = pos48 + 1;
                        b48[pos48] = 128;
                        ctxOut63 = ctx.out;
                        if ((@:privateAccess ctxOut63.size) < (@:privateAccess ctxOut63.pos) + 4) {
                            (@:privateAccess ctxOut63.__expand(0));
                        }
                        (@:privateAccess ctxOut63.b).setI32((@:privateAccess ctxOut63.pos), cy);
                        @:privateAccess ctxOut63.pos += 4;
                    }
            }
        }
    }
}

class Level_ZDoorContentClue {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_ZDoorContentClue {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return Pkg_level_ZDoorContentClue.CTreasure;
            case 2:
                return Pkg_level_ZDoorContentClue.CCursed;
            case 3:
                return Pkg_level_ZDoorContentClue.CShop;
            case 4:
                return Pkg_level_ZDoorContentClue.CKey;
            case 5:
                return Pkg_level_ZDoorContentClue.CExit;
            case 6:
                return Pkg_level_ZDoorContentClue.CTimedDoor;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_ZDoorContentClue): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case CTreasure:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case CCursed:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case CShop:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case CKey:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case CExit:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case CTimedDoor:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
            }
        }
    }
}

class Level_ZDoorType {
    public static function doUnserialize(ctx: hxbit.Serializer): Pkg_level_ZDoorType {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var17: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                var _req: Int = ctxInput2.get(ctxInPos2);
                if (_req == 128) {
                    _req = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return Pkg_level_ZDoorType.BossRune(_req);
            case 2:
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var28: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                var _n: Int = ctxInput3.get(ctxInPos3);
                if (_n == 128) {
                    _n = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return Pkg_level_ZDoorType.PerfectKills(_n);
            case 3:
                var _minutes: Float = ctx.input.getFloat(ctx.inPos);
                ctx.inPos += 4;
                return Pkg_level_ZDoorType.Timed(_minutes);
            case 4:
                return Pkg_level_ZDoorType.Conditional;
            case 5:
                return Pkg_level_ZDoorType.TumulusAntichamber;
            case 6:
                return Pkg_level_ZDoorType.CliffEnigma;
            case 7:
                return Pkg_level_ZDoorType.TrainingArena;
            case 8:
                return Pkg_level_ZDoorType.PurpleTeleport;
            case 9:
                return Pkg_level_ZDoorType.BossRushTeleport;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: Pkg_level_ZDoorType): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var ctxOut6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var ctxOut10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var ctxOut12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case BossRune(req):
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                    if (req >= 0 && req < 128) {
                        ctxOut3 = ctx.out;
                        if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                            (@:privateAccess ctxOut3.__expand(0));
                        }
                        b4 = (@:privateAccess ctxOut3.b);
                        pos4 = (@:privateAccess ctxOut3.pos);
                        @:privateAccess ctxOut3.pos = pos4 + 1;
                        b4[pos4] = req;
                    } else {
                        ctxOut4 = ctx.out;
                        if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                            (@:privateAccess ctxOut4.__expand(0));
                        }
                        b5 = (@:privateAccess ctxOut4.b);
                        pos5 = (@:privateAccess ctxOut4.pos);
                        @:privateAccess ctxOut4.pos = pos5 + 1;
                        b5[pos5] = 128;
                        ctxOut5 = ctx.out;
                        if ((@:privateAccess ctxOut5.size) < (@:privateAccess ctxOut5.pos) + 4) {
                            (@:privateAccess ctxOut5.__expand(0));
                        }
                        (@:privateAccess ctxOut5.b).setI32((@:privateAccess ctxOut5.pos), req);
                        @:privateAccess ctxOut5.pos += 4;
                    }
                case PerfectKills(n):
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut6.b);
                    pos6 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos6 + 1;
                    b6[pos6] = 2;
                    if (n >= 0 && n < 128) {
                        ctxOut7 = ctx.out;
                        if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                            (@:privateAccess ctxOut7.__expand(0));
                        }
                        b7 = (@:privateAccess ctxOut7.b);
                        pos7 = (@:privateAccess ctxOut7.pos);
                        @:privateAccess ctxOut7.pos = pos7 + 1;
                        b7[pos7] = n;
                    } else {
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        b8 = (@:privateAccess ctxOut8.b);
                        pos8 = (@:privateAccess ctxOut8.pos);
                        @:privateAccess ctxOut8.pos = pos8 + 1;
                        b8[pos8] = 128;
                        ctxOut9 = ctx.out;
                        if ((@:privateAccess ctxOut9.size) < (@:privateAccess ctxOut9.pos) + 4) {
                            (@:privateAccess ctxOut9.__expand(0));
                        }
                        (@:privateAccess ctxOut9.b).setI32((@:privateAccess ctxOut9.pos), n);
                        @:privateAccess ctxOut9.pos += 4;
                    }
                case Timed(minutes):
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut10.b);
                    pos9 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos9 + 1;
                    b9[pos9] = 3;
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.size) < (@:privateAccess ctxOut11.pos) + 4) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    if ((@:privateAccess ctxOut11.pos) & 3 == 0) {
                        (@:privateAccess ctxOut11.b).setF32((@:privateAccess ctxOut11.pos), minutes);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, minutes);
                        ((@:privateAccess ctxOut11.b)).blit((@:privateAccess ctxOut11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess ctxOut11.pos += 4;
                case Conditional:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut12.b);
                    pos10 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos10 + 1;
                    b10[pos10] = 4;
                case TumulusAntichamber:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut13.b);
                    pos11 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos11 + 1;
                    b11[pos11] = 5;
                case CliffEnigma:
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut14.b);
                    pos12 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos12 + 1;
                    b12[pos12] = 6;
                case TrainingArena:
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut15.b);
                    pos13 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos13 + 1;
                    b13[pos13] = 7;
                case PurpleTeleport:
                    ctxOut16 = ctx.out;
                    if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                        (@:privateAccess ctxOut16.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut16.b);
                    pos14 = (@:privateAccess ctxOut16.pos);
                    @:privateAccess ctxOut16.pos = pos14 + 1;
                    b14[pos14] = 8;
                case BossRushTeleport:
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut17.b);
                    pos15 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos15 + 1;
                    b15[pos15] = 9;
            }
        }
    }
}

class LootType {
    public static function doUnserialize(ctx: hxbit.Serializer): std.LootType {
        var _v: Int;
        var v0: String;
        var _i: tool.InventItem;
        var _sprId: String;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var24: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                _v = ctxInput2.get(ctxInPos2);
                if (_v == 128) {
                    _v = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return std.LootType.MoneyGold(_v);
            case 2:
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var35: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                _v = ctxInput3.get(ctxInPos3);
                if (_v == 128) {
                    _v = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return std.LootType.MoneyGem(_v);
            case 3:
                return std.LootType.GenericCell;
            case 4:
                return std.LootType.GenericCellBonus;
            case 5:
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                var var49: Int = ctxInPos4;
                ctx.inPos = ctxInPos4 + 1;
                var var51: Int = ctxInput4.get(ctxInPos4);
                if (var51 == 128) {
                    var51 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var51 == 0) {
                    v0 = null;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var51 - 1, null);
                    ctx.inPos += var51 - 1;
                }
                return std.LootType.Blueprint(v0);
            case 6:
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                return std.LootType.InvItem(_i);
            case 7:
                _i = (cast ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var ctxInput5: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var74: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                var var76: Int = ctxInput5.get(ctxInPos5);
                if (var76 == 128) {
                    var76 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var76 == 0) {
                    _sprId = null;
                } else {
                    _sprId = ctx.input.getString(ctx.inPos, var76 - 1, null);
                    ctx.inPos += var76 - 1;
                }
                return std.LootType.Ammo(_i, _sprId);
            case 8:
                return std.LootType.LeechDrop;
            case 9:
                var _prct: Float = ctx.input.getFloat(ctx.inPos);
                ctx.inPos += 4;
                return std.LootType.HealDrop(_prct);
            case 10:
                var ctxInput6: haxe.io.Bytes = ctx.input;
                var ctxInPos6: Int = ctx.inPos;
                var var102: Int = ctxInPos6;
                ctx.inPos = ctxInPos6 + 1;
                _v = ctxInput6.get(ctxInPos6);
                if (_v == 128) {
                    _v = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return std.LootType.MoneyGoldCombo(_v);
            case 11:
                var ctxInput7: haxe.io.Bytes = ctx.input;
                var ctxInPos7: Int = ctx.inPos;
                var var114: Int = ctxInPos7;
                ctx.inPos = ctxInPos7 + 1;
                _v = ctxInput7.get(ctxInPos7);
                if (_v == 128) {
                    _v = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return std.LootType.MoneyGemCombo(_v);
            case 12:
                var ctxInput8: haxe.io.Bytes = ctx.input;
                var ctxInPos8: Int = ctx.inPos;
                ctx.inPos = ctxInPos8 + 1;
                var _big: Bool = ctxInput8.get(ctxInPos8) != 0;
                return std.LootType.Heart(_big);
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.LootType): Void {
        var v1: Int;
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var ctxOut6: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var ctxOut10: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var i1001: String;
        var ctxOut12: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ofString2: haxe.io.Bytes;
        var var139: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var ctxOut17: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var i: tool.InventItem;
        var ctxOut18: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ofString3: haxe.io.Bytes;
        var var206: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var ctxOut23: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var ctxOut26: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut28: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var ctxOut30: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var ctxOut34: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var var369: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case MoneyGold(enumParam381):
                    v1 = enumParam381;
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                    if (v1 >= 0 && v1 < 128) {
                        ctxOut3 = ctx.out;
                        if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                            (@:privateAccess ctxOut3.__expand(0));
                        }
                        b4 = (@:privateAccess ctxOut3.b);
                        pos4 = (@:privateAccess ctxOut3.pos);
                        @:privateAccess ctxOut3.pos = pos4 + 1;
                        b4[pos4] = v1;
                    } else {
                        ctxOut4 = ctx.out;
                        if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                            (@:privateAccess ctxOut4.__expand(0));
                        }
                        b5 = (@:privateAccess ctxOut4.b);
                        pos5 = (@:privateAccess ctxOut4.pos);
                        @:privateAccess ctxOut4.pos = pos5 + 1;
                        b5[pos5] = 128;
                        ctxOut5 = ctx.out;
                        if ((@:privateAccess ctxOut5.size) < (@:privateAccess ctxOut5.pos) + 4) {
                            (@:privateAccess ctxOut5.__expand(0));
                        }
                        (@:privateAccess ctxOut5.b).setI32((@:privateAccess ctxOut5.pos), v1);
                        @:privateAccess ctxOut5.pos += 4;
                    }
                case MoneyGem(enumParam382):
                    v1 = enumParam382;
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut6.b);
                    pos6 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos6 + 1;
                    b6[pos6] = 2;
                    if (v1 >= 0 && v1 < 128) {
                        ctxOut7 = ctx.out;
                        if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                            (@:privateAccess ctxOut7.__expand(0));
                        }
                        b7 = (@:privateAccess ctxOut7.b);
                        pos7 = (@:privateAccess ctxOut7.pos);
                        @:privateAccess ctxOut7.pos = pos7 + 1;
                        b7[pos7] = v1;
                    } else {
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        b8 = (@:privateAccess ctxOut8.b);
                        pos8 = (@:privateAccess ctxOut8.pos);
                        @:privateAccess ctxOut8.pos = pos8 + 1;
                        b8[pos8] = 128;
                        ctxOut9 = ctx.out;
                        if ((@:privateAccess ctxOut9.size) < (@:privateAccess ctxOut9.pos) + 4) {
                            (@:privateAccess ctxOut9.__expand(0));
                        }
                        (@:privateAccess ctxOut9.b).setI32((@:privateAccess ctxOut9.pos), v1);
                        @:privateAccess ctxOut9.pos += 4;
                    }
                case GenericCell:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut10.b);
                    pos9 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos9 + 1;
                    b9[pos9] = 3;
                case GenericCellBonus:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut11.b);
                    pos10 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos10 + 1;
                    b10[pos10] = 4;
                case Blueprint(enumParam383):
                    i1001 = enumParam383;
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut12.b);
                    pos11 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos11 + 1;
                    b11[pos11] = 5;
                    if (i1001 == null) {
                        ctxOut13 = ctx.out;
                        if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                            (@:privateAccess ctxOut13.__expand(0));
                        }
                        b12 = (@:privateAccess ctxOut13.b);
                        pos12 = (@:privateAccess ctxOut13.pos);
                        @:privateAccess ctxOut13.pos = pos12 + 1;
                        b12[pos12] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(i1001, null);
                        var139 = ofString2.length + 1;
                        if (var139 >= 0 && var139 < 128) {
                            ctxOut14 = ctx.out;
                            if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                                (@:privateAccess ctxOut14.__expand(0));
                            }
                            b13 = (@:privateAccess ctxOut14.b);
                            pos13 = (@:privateAccess ctxOut14.pos);
                            @:privateAccess ctxOut14.pos = pos13 + 1;
                            b13[pos13] = var139;
                        } else {
                            ctxOut15 = ctx.out;
                            if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                                (@:privateAccess ctxOut15.__expand(0));
                            }
                            b14 = (@:privateAccess ctxOut15.b);
                            pos14 = (@:privateAccess ctxOut15.pos);
                            @:privateAccess ctxOut15.pos = pos14 + 1;
                            b14[pos14] = 128;
                            ctxOut16 = ctx.out;
                            if ((@:privateAccess ctxOut16.size) < (@:privateAccess ctxOut16.pos) + 4) {
                                (@:privateAccess ctxOut16.__expand(0));
                            }
                            (@:privateAccess ctxOut16.b).setI32((@:privateAccess ctxOut16.pos), var139);
                            @:privateAccess ctxOut16.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                case InvItem(i1):
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut17.b);
                    pos15 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos15 + 1;
                    b15[pos15] = 6;
                    ctx.addKnownRef(i1);
                case Ammo(enumParam384, sprId):
                    i = enumParam384;
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut18.b);
                    pos16 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos16 + 1;
                    b16[pos16] = 7;
                    ctx.addKnownRef(i);
                    if (sprId == null) {
                        ctxOut19 = ctx.out;
                        if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                            (@:privateAccess ctxOut19.__expand(0));
                        }
                        b17 = (@:privateAccess ctxOut19.b);
                        pos17 = (@:privateAccess ctxOut19.pos);
                        @:privateAccess ctxOut19.pos = pos17 + 1;
                        b17[pos17] = 0;
                    } else {
                        ofString3 = haxe.io.Bytes.ofString(sprId, null);
                        var206 = ofString3.length + 1;
                        if (var206 >= 0 && var206 < 128) {
                            ctxOut20 = ctx.out;
                            if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                                (@:privateAccess ctxOut20.__expand(0));
                            }
                            b18 = (@:privateAccess ctxOut20.b);
                            pos18 = (@:privateAccess ctxOut20.pos);
                            @:privateAccess ctxOut20.pos = pos18 + 1;
                            b18[pos18] = var206;
                        } else {
                            ctxOut21 = ctx.out;
                            if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                                (@:privateAccess ctxOut21.__expand(0));
                            }
                            b19 = (@:privateAccess ctxOut21.b);
                            pos19 = (@:privateAccess ctxOut21.pos);
                            @:privateAccess ctxOut21.pos = pos19 + 1;
                            b19[pos19] = 128;
                            ctxOut22 = ctx.out;
                            if ((@:privateAccess ctxOut22.size) < (@:privateAccess ctxOut22.pos) + 4) {
                                (@:privateAccess ctxOut22.__expand(0));
                            }
                            (@:privateAccess ctxOut22.b).setI32((@:privateAccess ctxOut22.pos), var206);
                            @:privateAccess ctxOut22.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                    }
                case LeechDrop:
                    ctxOut23 = ctx.out;
                    if ((@:privateAccess ctxOut23.pos) == (@:privateAccess ctxOut23.size)) {
                        (@:privateAccess ctxOut23.__expand(0));
                    }
                    b20 = (@:privateAccess ctxOut23.b);
                    pos20 = (@:privateAccess ctxOut23.pos);
                    @:privateAccess ctxOut23.pos = pos20 + 1;
                    b20[pos20] = 8;
                case HealDrop(prct):
                    ctxOut24 = ctx.out;
                    if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                        (@:privateAccess ctxOut24.__expand(0));
                    }
                    b21 = (@:privateAccess ctxOut24.b);
                    pos21 = (@:privateAccess ctxOut24.pos);
                    @:privateAccess ctxOut24.pos = pos21 + 1;
                    b21[pos21] = 9;
                    ctxOut25 = ctx.out;
                    if ((@:privateAccess ctxOut25.size) < (@:privateAccess ctxOut25.pos) + 4) {
                        (@:privateAccess ctxOut25.__expand(0));
                    }
                    if ((@:privateAccess ctxOut25.pos) & 3 == 0) {
                        (@:privateAccess ctxOut25.b).setF32((@:privateAccess ctxOut25.pos), prct);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, prct);
                        ((@:privateAccess ctxOut25.b)).blit((@:privateAccess ctxOut25.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess ctxOut25.pos += 4;
                case MoneyGoldCombo(enumParam385):
                    v1 = enumParam385;
                    ctxOut26 = ctx.out;
                    if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                        (@:privateAccess ctxOut26.__expand(0));
                    }
                    b22 = (@:privateAccess ctxOut26.b);
                    pos22 = (@:privateAccess ctxOut26.pos);
                    @:privateAccess ctxOut26.pos = pos22 + 1;
                    b22[pos22] = 10;
                    if (v1 >= 0 && v1 < 128) {
                        ctxOut27 = ctx.out;
                        if ((@:privateAccess ctxOut27.pos) == (@:privateAccess ctxOut27.size)) {
                            (@:privateAccess ctxOut27.__expand(0));
                        }
                        b23 = (@:privateAccess ctxOut27.b);
                        pos23 = (@:privateAccess ctxOut27.pos);
                        @:privateAccess ctxOut27.pos = pos23 + 1;
                        b23[pos23] = v1;
                    } else {
                        ctxOut28 = ctx.out;
                        if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                            (@:privateAccess ctxOut28.__expand(0));
                        }
                        b24 = (@:privateAccess ctxOut28.b);
                        pos24 = (@:privateAccess ctxOut28.pos);
                        @:privateAccess ctxOut28.pos = pos24 + 1;
                        b24[pos24] = 128;
                        ctxOut29 = ctx.out;
                        if ((@:privateAccess ctxOut29.size) < (@:privateAccess ctxOut29.pos) + 4) {
                            (@:privateAccess ctxOut29.__expand(0));
                        }
                        (@:privateAccess ctxOut29.b).setI32((@:privateAccess ctxOut29.pos), v1);
                        @:privateAccess ctxOut29.pos += 4;
                    }
                case MoneyGemCombo(enumParam386):
                    v1 = enumParam386;
                    ctxOut30 = ctx.out;
                    if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                        (@:privateAccess ctxOut30.__expand(0));
                    }
                    b25 = (@:privateAccess ctxOut30.b);
                    pos25 = (@:privateAccess ctxOut30.pos);
                    @:privateAccess ctxOut30.pos = pos25 + 1;
                    b25[pos25] = 11;
                    if (v1 >= 0 && v1 < 128) {
                        ctxOut31 = ctx.out;
                        if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                            (@:privateAccess ctxOut31.__expand(0));
                        }
                        b26 = (@:privateAccess ctxOut31.b);
                        pos26 = (@:privateAccess ctxOut31.pos);
                        @:privateAccess ctxOut31.pos = pos26 + 1;
                        b26[pos26] = v1;
                    } else {
                        ctxOut32 = ctx.out;
                        if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                            (@:privateAccess ctxOut32.__expand(0));
                        }
                        b27 = (@:privateAccess ctxOut32.b);
                        pos27 = (@:privateAccess ctxOut32.pos);
                        @:privateAccess ctxOut32.pos = pos27 + 1;
                        b27[pos27] = 128;
                        ctxOut33 = ctx.out;
                        if ((@:privateAccess ctxOut33.size) < (@:privateAccess ctxOut33.pos) + 4) {
                            (@:privateAccess ctxOut33.__expand(0));
                        }
                        (@:privateAccess ctxOut33.b).setI32((@:privateAccess ctxOut33.pos), v1);
                        @:privateAccess ctxOut33.pos += 4;
                    }
                case Heart(big):
                    ctxOut34 = ctx.out;
                    if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                        (@:privateAccess ctxOut34.__expand(0));
                    }
                    b28 = (@:privateAccess ctxOut34.b);
                    pos28 = (@:privateAccess ctxOut34.pos);
                    @:privateAccess ctxOut34.pos = pos28 + 1;
                    b28[pos28] = 12;
                    var369 = (big ? 1 : 0);
                    ctxOut35 = ctx.out;
                    if ((@:privateAccess ctxOut35.pos) == (@:privateAccess ctxOut35.size)) {
                        (@:privateAccess ctxOut35.__expand(0));
                    }
                    b29 = (@:privateAccess ctxOut35.b);
                    pos29 = (@:privateAccess ctxOut35.pos);
                    @:privateAccess ctxOut35.pos = pos29 + 1;
                    b29[pos29] = var369;
            }
        }
    }
}

class Tool_HeadMode {
    public static function doUnserialize(ctx: hxbit.Serializer): tool.HeadMode {
        var _coreCol: Int;
        var _smokeCol: Int;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return tool.HeadMode.None;
            case 2:
                return tool.HeadMode.Normal;
            case 3:
                return tool.HeadMode.NormalNoEye;
            case 4:
                return tool.HeadMode.EyeOnly;
            case 5:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var22: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                _coreCol = ctxInput2.get(ctxInPos2);
                if (_coreCol == 128) {
                    _coreCol = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var11: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                _smokeCol = ctxInput3.get(ctxInPos3);
                if (_smokeCol == 128) {
                    _smokeCol = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return tool.HeadMode.Fire(_coreCol, _smokeCol);
            case 6:
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                var var42: Int = ctxInPos4;
                ctx.inPos = ctxInPos4 + 1;
                _coreCol = ctxInput4.get(ctxInPos4);
                if (_coreCol == 128) {
                    _coreCol = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                var ctxInput5: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var53: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                _smokeCol = ctxInput5.get(ctxInPos5);
                if (_smokeCol == 128) {
                    _smokeCol = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                return tool.HeadMode.Electric(_coreCol, _smokeCol);
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: tool.HeadMode): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var smokeCol: Int;
        var coreCol: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var ctxOut10: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var ctxOut13: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var ctxOut17: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case None:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Normal:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case NormalNoEye:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case EyeOnly:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case Fire(enumParam191, enumParam190):
                    smokeCol = enumParam190;
                    coreCol = enumParam191;
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                    if ((coreCol : UInt) >= (0 : UInt) && (coreCol : UInt) < (128 : UInt)) {
                        ctxOut7 = ctx.out;
                        if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                            (@:privateAccess ctxOut7.__expand(0));
                        }
                        b8 = (@:privateAccess ctxOut7.b);
                        pos8 = (@:privateAccess ctxOut7.pos);
                        @:privateAccess ctxOut7.pos = pos8 + 1;
                        b8[pos8] = coreCol;
                    } else {
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        b9 = (@:privateAccess ctxOut8.b);
                        pos9 = (@:privateAccess ctxOut8.pos);
                        @:privateAccess ctxOut8.pos = pos9 + 1;
                        b9[pos9] = 128;
                        ctxOut9 = ctx.out;
                        if ((@:privateAccess ctxOut9.size) < (@:privateAccess ctxOut9.pos) + 4) {
                            (@:privateAccess ctxOut9.__expand(0));
                        }
                        (@:privateAccess ctxOut9.b).setI32((@:privateAccess ctxOut9.pos), coreCol);
                        @:privateAccess ctxOut9.pos += 4;
                    }
                    if ((smokeCol : UInt) >= (0 : UInt) && (smokeCol : UInt) < (128 : UInt)) {
                        ctxOut10 = ctx.out;
                        if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                            (@:privateAccess ctxOut10.__expand(0));
                        }
                        b10 = (@:privateAccess ctxOut10.b);
                        pos10 = (@:privateAccess ctxOut10.pos);
                        @:privateAccess ctxOut10.pos = pos10 + 1;
                        b10[pos10] = smokeCol;
                    } else {
                        ctxOut11 = ctx.out;
                        if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                            (@:privateAccess ctxOut11.__expand(0));
                        }
                        b11 = (@:privateAccess ctxOut11.b);
                        pos11 = (@:privateAccess ctxOut11.pos);
                        @:privateAccess ctxOut11.pos = pos11 + 1;
                        b11[pos11] = 128;
                        ctxOut12 = ctx.out;
                        if ((@:privateAccess ctxOut12.size) < (@:privateAccess ctxOut12.pos) + 4) {
                            (@:privateAccess ctxOut12.__expand(0));
                        }
                        (@:privateAccess ctxOut12.b).setI32((@:privateAccess ctxOut12.pos), smokeCol);
                        @:privateAccess ctxOut12.pos += 4;
                    }
                case Electric(enumParam193, enumParam192):
                    smokeCol = enumParam192;
                    coreCol = enumParam193;
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut13.b);
                    pos12 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos12 + 1;
                    b12[pos12] = 6;
                    if ((coreCol : UInt) >= (0 : UInt) && (coreCol : UInt) < (128 : UInt)) {
                        ctxOut14 = ctx.out;
                        if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                            (@:privateAccess ctxOut14.__expand(0));
                        }
                        b13 = (@:privateAccess ctxOut14.b);
                        pos13 = (@:privateAccess ctxOut14.pos);
                        @:privateAccess ctxOut14.pos = pos13 + 1;
                        b13[pos13] = coreCol;
                    } else {
                        ctxOut15 = ctx.out;
                        if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                            (@:privateAccess ctxOut15.__expand(0));
                        }
                        b14 = (@:privateAccess ctxOut15.b);
                        pos14 = (@:privateAccess ctxOut15.pos);
                        @:privateAccess ctxOut15.pos = pos14 + 1;
                        b14[pos14] = 128;
                        ctxOut16 = ctx.out;
                        if ((@:privateAccess ctxOut16.size) < (@:privateAccess ctxOut16.pos) + 4) {
                            (@:privateAccess ctxOut16.__expand(0));
                        }
                        (@:privateAccess ctxOut16.b).setI32((@:privateAccess ctxOut16.pos), coreCol);
                        @:privateAccess ctxOut16.pos += 4;
                    }
                    if ((smokeCol : UInt) >= (0 : UInt) && (smokeCol : UInt) < (128 : UInt)) {
                        ctxOut17 = ctx.out;
                        if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                            (@:privateAccess ctxOut17.__expand(0));
                        }
                        b15 = (@:privateAccess ctxOut17.b);
                        pos15 = (@:privateAccess ctxOut17.pos);
                        @:privateAccess ctxOut17.pos = pos15 + 1;
                        b15[pos15] = smokeCol;
                    } else {
                        ctxOut18 = ctx.out;
                        if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                            (@:privateAccess ctxOut18.__expand(0));
                        }
                        b16 = (@:privateAccess ctxOut18.b);
                        pos16 = (@:privateAccess ctxOut18.pos);
                        @:privateAccess ctxOut18.pos = pos16 + 1;
                        b16[pos16] = 128;
                        ctxOut19 = ctx.out;
                        if ((@:privateAccess ctxOut19.size) < (@:privateAccess ctxOut19.pos) + 4) {
                            (@:privateAccess ctxOut19.__expand(0));
                        }
                        (@:privateAccess ctxOut19.b).setI32((@:privateAccess ctxOut19.pos), smokeCol);
                        @:privateAccess ctxOut19.pos += 4;
                    }
            }
        }
    }
}

class Tool_InventItemKind {
    public static function doUnserialize(ctx: hxbit.Serializer): tool.InventItemKind {
        var v0: String;
        var _k: String;
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                var ctxInput2: haxe.io.Bytes = ctx.input;
                var ctxInPos2: Int = ctx.inPos;
                var var18: Int = ctxInPos2;
                ctx.inPos = ctxInPos2 + 1;
                var var20: Int = ctxInput2.get(ctxInPos2);
                if (var20 == 128) {
                    var20 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var20 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var20 - 1, null);
                    _k = v0;
                    ctx.inPos += var20 - 1;
                }
                return tool.InventItemKind.Weapon(v0);
            case 2:
                var ctxInput3: haxe.io.Bytes = ctx.input;
                var ctxInPos3: Int = ctx.inPos;
                var var36: Int = ctxInPos3;
                ctx.inPos = ctxInPos3 + 1;
                var var38: Int = ctxInput3.get(ctxInPos3);
                if (var38 == 128) {
                    var38 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var38 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var38 - 1, null);
                    _k = v0;
                    ctx.inPos += var38 - 1;
                }
                return tool.InventItemKind.Active(v0);
            case 3:
                var ctxInput4: haxe.io.Bytes = ctx.input;
                var ctxInPos4: Int = ctx.inPos;
                var var57: Int = ctxInPos4;
                ctx.inPos = ctxInPos4 + 1;
                var var59: Int = ctxInput4.get(ctxInPos4);
                if (var59 == 128) {
                    var59 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var59 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var59 - 1, null);
                    _k = v0;
                    ctx.inPos += var59 - 1;
                }
                return tool.InventItemKind.Talisman(v0);
            case 4:
                var ctxInput5: haxe.io.Bytes = ctx.input;
                var ctxInPos5: Int = ctx.inPos;
                var var78: Int = ctxInPos5;
                ctx.inPos = ctxInPos5 + 1;
                var var80: Int = ctxInput5.get(ctxInPos5);
                if (var80 == 128) {
                    var80 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var80 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var80 - 1, null);
                    _k = v0;
                    ctx.inPos += var80 - 1;
                }
                return tool.InventItemKind.BagItem(v0);
            case 5:
                return tool.InventItemKind.__D_Passive;
            case 6:
                var ctxInput6: haxe.io.Bytes = ctx.input;
                var ctxInPos6: Int = ctx.inPos;
                var var100: Int = ctxInPos6;
                ctx.inPos = ctxInPos6 + 1;
                var var102: Int = ctxInput6.get(ctxInPos6);
                if (var102 == 128) {
                    var102 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var102 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var102 - 1, null);
                    _k = v0;
                    ctx.inPos += var102 - 1;
                }
                return tool.InventItemKind.Consumable(v0);
            case 7:
                var ctxInput7: haxe.io.Bytes = ctx.input;
                var ctxInPos7: Int = ctx.inPos;
                var var121: Int = ctxInPos7;
                ctx.inPos = ctxInPos7 + 1;
                var var123: Int = ctxInput7.get(ctxInPos7);
                if (var123 == 128) {
                    var123 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var123 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var123 - 1, null);
                    _k = v0;
                    ctx.inPos += var123 - 1;
                }
                return tool.InventItemKind.PreciousLoot(v0);
            case 8:
                var ctxInput8: haxe.io.Bytes = ctx.input;
                var ctxInPos8: Int = ctx.inPos;
                var var142: Int = ctxInPos8;
                ctx.inPos = ctxInPos8 + 1;
                var var144: Int = ctxInput8.get(ctxInPos8);
                if (var144 == 128) {
                    var144 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var144 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var144 - 1, null);
                    _k = v0;
                    ctx.inPos += var144 - 1;
                }
                return tool.InventItemKind.Meta(v0);
            case 9:
                var ctxInput9: haxe.io.Bytes = ctx.input;
                var ctxInPos9: Int = ctx.inPos;
                var var163: Int = ctxInPos9;
                ctx.inPos = ctxInPos9 + 1;
                var var165: Int = ctxInput9.get(ctxInPos9);
                if (var165 == 128) {
                    var165 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var165 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var165 - 1, null);
                    _k = v0;
                    ctx.inPos += var165 - 1;
                }
                return tool.InventItemKind.Perk(v0);
            case 10:
                var ctxInput10: haxe.io.Bytes = ctx.input;
                var ctxInPos10: Int = ctx.inPos;
                var var184: Int = ctxInPos10;
                ctx.inPos = ctxInPos10 + 1;
                var var186: Int = ctxInput10.get(ctxInPos10);
                if (var186 == 128) {
                    var186 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var186 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var186 - 1, null);
                    _k = v0;
                    ctx.inPos += var186 - 1;
                }
                return tool.InventItemKind.Skin(v0);
            case 11:
                var ctxInput11: haxe.io.Bytes = ctx.input;
                var ctxInPos11: Int = ctx.inPos;
                var var205: Int = ctxInPos11;
                ctx.inPos = ctxInPos11 + 1;
                var var207: Int = ctxInput11.get(ctxInPos11);
                if (var207 == 128) {
                    var207 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var207 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var207 - 1, null);
                    _k = v0;
                    ctx.inPos += var207 - 1;
                }
                return tool.InventItemKind.Head(v0);
            case 12:
                var ctxInput12: haxe.io.Bytes = ctx.input;
                var ctxInPos12: Int = ctx.inPos;
                var var226: Int = ctxInPos12;
                ctx.inPos = ctxInPos12 + 1;
                var var228: Int = ctxInput12.get(ctxInPos12);
                if (var228 == 128) {
                    var228 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var228 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var228 - 1, null);
                    _k = v0;
                    ctx.inPos += var228 - 1;
                }
                return tool.InventItemKind.Aspect(v0);
            case 13:
                var ctxInput13: haxe.io.Bytes = ctx.input;
                var ctxInPos13: Int = ctx.inPos;
                var var247: Int = ctxInPos13;
                ctx.inPos = ctxInPos13 + 1;
                var var249: Int = ctxInput13.get(ctxInPos13);
                if (var249 == 128) {
                    var249 = ctx.input.getInt32(ctx.inPos);
                    ctx.inPos += 4;
                }
                if (var249 == 0) {
                    v0 = null;
                    _k = v0;
                } else {
                    v0 = ctx.input.getString(ctx.inPos, var249 - 1, null);
                    _k = v0;
                    ctx.inPos += var249 - 1;
                }
                return tool.InventItemKind.BossRushStatueUnlock(v0);
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: tool.InventItemKind): Void {
        var k: String;
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ofString2: haxe.io.Bytes;
        var var37: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var ctxOut7: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ofString3: haxe.io.Bytes;
        var var93: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var ctxOut12: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ofString4: haxe.io.Bytes;
        var var150: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var ctxOut17: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ofString5: haxe.io.Bytes;
        var var207: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var ctxOut22: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ofString6: haxe.io.Bytes;
        var var273: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var ctxOut28: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ofString7: haxe.io.Bytes;
        var var330: Int;
        var ctxOut30: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var ctxOut33: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ofString8: haxe.io.Bytes;
        var var387: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var ctxOut36: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var ctxOut38: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ctxOut39: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ofString9: haxe.io.Bytes;
        var var444: Int;
        var ctxOut40: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut41: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ctxOut42: haxe.io.BytesBuffer;
        var ctxOut43: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var ctxOut44: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var ofString10: haxe.io.Bytes;
        var var501: Int;
        var ctxOut45: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ctxOut46: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var ctxOut47: haxe.io.BytesBuffer;
        var ctxOut48: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var ctxOut49: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var ofString11: haxe.io.Bytes;
        var var558: Int;
        var ctxOut50: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var ctxOut51: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var ctxOut52: haxe.io.BytesBuffer;
        var ctxOut53: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var ctxOut54: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var ofString12: haxe.io.Bytes;
        var var615: Int;
        var ctxOut55: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var ctxOut56: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var ctxOut57: haxe.io.BytesBuffer;
        var ctxOut58: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var ctxOut59: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var ofString13: haxe.io.Bytes;
        var var672: Int;
        var ctxOut60: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var ctxOut61: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var ctxOut62: haxe.io.BytesBuffer;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Weapon(enumParam708):
                    k = enumParam708;
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                    if (k == null) {
                        ctxOut3 = ctx.out;
                        if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                            (@:privateAccess ctxOut3.__expand(0));
                        }
                        b4 = (@:privateAccess ctxOut3.b);
                        pos4 = (@:privateAccess ctxOut3.pos);
                        @:privateAccess ctxOut3.pos = pos4 + 1;
                        b4[pos4] = 0;
                    } else {
                        ofString2 = haxe.io.Bytes.ofString(k, null);
                        var37 = ofString2.length + 1;
                        if (var37 >= 0 && var37 < 128) {
                            ctxOut4 = ctx.out;
                            if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                                (@:privateAccess ctxOut4.__expand(0));
                            }
                            b5 = (@:privateAccess ctxOut4.b);
                            pos5 = (@:privateAccess ctxOut4.pos);
                            @:privateAccess ctxOut4.pos = pos5 + 1;
                            b5[pos5] = var37;
                        } else {
                            ctxOut5 = ctx.out;
                            if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                                (@:privateAccess ctxOut5.__expand(0));
                            }
                            b6 = (@:privateAccess ctxOut5.b);
                            pos6 = (@:privateAccess ctxOut5.pos);
                            @:privateAccess ctxOut5.pos = pos6 + 1;
                            b6[pos6] = 128;
                            ctxOut6 = ctx.out;
                            if ((@:privateAccess ctxOut6.size) < (@:privateAccess ctxOut6.pos) + 4) {
                                (@:privateAccess ctxOut6.__expand(0));
                            }
                            (@:privateAccess ctxOut6.b).setI32((@:privateAccess ctxOut6.pos), var37);
                            @:privateAccess ctxOut6.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                    }
                case Active(enumParam709):
                    k = enumParam709;
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut7.b);
                    pos7 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos7 + 1;
                    b7[pos7] = 2;
                    if (k == null) {
                        ctxOut8 = ctx.out;
                        if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                            (@:privateAccess ctxOut8.__expand(0));
                        }
                        b8 = (@:privateAccess ctxOut8.b);
                        pos8 = (@:privateAccess ctxOut8.pos);
                        @:privateAccess ctxOut8.pos = pos8 + 1;
                        b8[pos8] = 0;
                    } else {
                        ofString3 = haxe.io.Bytes.ofString(k, null);
                        var93 = ofString3.length + 1;
                        if (var93 >= 0 && var93 < 128) {
                            ctxOut9 = ctx.out;
                            if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                                (@:privateAccess ctxOut9.__expand(0));
                            }
                            b9 = (@:privateAccess ctxOut9.b);
                            pos9 = (@:privateAccess ctxOut9.pos);
                            @:privateAccess ctxOut9.pos = pos9 + 1;
                            b9[pos9] = var93;
                        } else {
                            ctxOut10 = ctx.out;
                            if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                                (@:privateAccess ctxOut10.__expand(0));
                            }
                            b10 = (@:privateAccess ctxOut10.b);
                            pos10 = (@:privateAccess ctxOut10.pos);
                            @:privateAccess ctxOut10.pos = pos10 + 1;
                            b10[pos10] = 128;
                            ctxOut11 = ctx.out;
                            if ((@:privateAccess ctxOut11.size) < (@:privateAccess ctxOut11.pos) + 4) {
                                (@:privateAccess ctxOut11.__expand(0));
                            }
                            (@:privateAccess ctxOut11.b).setI32((@:privateAccess ctxOut11.pos), var93);
                            @:privateAccess ctxOut11.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                    }
                case Talisman(enumParam710):
                    k = enumParam710;
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut12.b);
                    pos11 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos11 + 1;
                    b11[pos11] = 3;
                    if (k == null) {
                        ctxOut13 = ctx.out;
                        if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                            (@:privateAccess ctxOut13.__expand(0));
                        }
                        b12 = (@:privateAccess ctxOut13.b);
                        pos12 = (@:privateAccess ctxOut13.pos);
                        @:privateAccess ctxOut13.pos = pos12 + 1;
                        b12[pos12] = 0;
                    } else {
                        ofString4 = haxe.io.Bytes.ofString(k, null);
                        var150 = ofString4.length + 1;
                        if (var150 >= 0 && var150 < 128) {
                            ctxOut14 = ctx.out;
                            if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                                (@:privateAccess ctxOut14.__expand(0));
                            }
                            b13 = (@:privateAccess ctxOut14.b);
                            pos13 = (@:privateAccess ctxOut14.pos);
                            @:privateAccess ctxOut14.pos = pos13 + 1;
                            b13[pos13] = var150;
                        } else {
                            ctxOut15 = ctx.out;
                            if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                                (@:privateAccess ctxOut15.__expand(0));
                            }
                            b14 = (@:privateAccess ctxOut15.b);
                            pos14 = (@:privateAccess ctxOut15.pos);
                            @:privateAccess ctxOut15.pos = pos14 + 1;
                            b14[pos14] = 128;
                            ctxOut16 = ctx.out;
                            if ((@:privateAccess ctxOut16.size) < (@:privateAccess ctxOut16.pos) + 4) {
                                (@:privateAccess ctxOut16.__expand(0));
                            }
                            (@:privateAccess ctxOut16.b).setI32((@:privateAccess ctxOut16.pos), var150);
                            @:privateAccess ctxOut16.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                    }
                case BagItem(enumParam711):
                    k = enumParam711;
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut17.b);
                    pos15 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos15 + 1;
                    b15[pos15] = 4;
                    if (k == null) {
                        ctxOut18 = ctx.out;
                        if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                            (@:privateAccess ctxOut18.__expand(0));
                        }
                        b16 = (@:privateAccess ctxOut18.b);
                        pos16 = (@:privateAccess ctxOut18.pos);
                        @:privateAccess ctxOut18.pos = pos16 + 1;
                        b16[pos16] = 0;
                    } else {
                        ofString5 = haxe.io.Bytes.ofString(k, null);
                        var207 = ofString5.length + 1;
                        if (var207 >= 0 && var207 < 128) {
                            ctxOut19 = ctx.out;
                            if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                                (@:privateAccess ctxOut19.__expand(0));
                            }
                            b17 = (@:privateAccess ctxOut19.b);
                            pos17 = (@:privateAccess ctxOut19.pos);
                            @:privateAccess ctxOut19.pos = pos17 + 1;
                            b17[pos17] = var207;
                        } else {
                            ctxOut20 = ctx.out;
                            if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                                (@:privateAccess ctxOut20.__expand(0));
                            }
                            b18 = (@:privateAccess ctxOut20.b);
                            pos18 = (@:privateAccess ctxOut20.pos);
                            @:privateAccess ctxOut20.pos = pos18 + 1;
                            b18[pos18] = 128;
                            ctxOut21 = ctx.out;
                            if ((@:privateAccess ctxOut21.size) < (@:privateAccess ctxOut21.pos) + 4) {
                                (@:privateAccess ctxOut21.__expand(0));
                            }
                            (@:privateAccess ctxOut21.b).setI32((@:privateAccess ctxOut21.pos), var207);
                            @:privateAccess ctxOut21.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                    }
                case __D_Passive:
                    ctxOut22 = ctx.out;
                    if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                        (@:privateAccess ctxOut22.__expand(0));
                    }
                    b19 = (@:privateAccess ctxOut22.b);
                    pos19 = (@:privateAccess ctxOut22.pos);
                    @:privateAccess ctxOut22.pos = pos19 + 1;
                    b19[pos19] = 5;
                case Consumable(enumParam712):
                    k = enumParam712;
                    ctxOut23 = ctx.out;
                    if ((@:privateAccess ctxOut23.pos) == (@:privateAccess ctxOut23.size)) {
                        (@:privateAccess ctxOut23.__expand(0));
                    }
                    b20 = (@:privateAccess ctxOut23.b);
                    pos20 = (@:privateAccess ctxOut23.pos);
                    @:privateAccess ctxOut23.pos = pos20 + 1;
                    b20[pos20] = 6;
                    if (k == null) {
                        ctxOut24 = ctx.out;
                        if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                            (@:privateAccess ctxOut24.__expand(0));
                        }
                        b21 = (@:privateAccess ctxOut24.b);
                        pos21 = (@:privateAccess ctxOut24.pos);
                        @:privateAccess ctxOut24.pos = pos21 + 1;
                        b21[pos21] = 0;
                    } else {
                        ofString6 = haxe.io.Bytes.ofString(k, null);
                        var273 = ofString6.length + 1;
                        if (var273 >= 0 && var273 < 128) {
                            ctxOut25 = ctx.out;
                            if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                                (@:privateAccess ctxOut25.__expand(0));
                            }
                            b22 = (@:privateAccess ctxOut25.b);
                            pos22 = (@:privateAccess ctxOut25.pos);
                            @:privateAccess ctxOut25.pos = pos22 + 1;
                            b22[pos22] = var273;
                        } else {
                            ctxOut26 = ctx.out;
                            if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                                (@:privateAccess ctxOut26.__expand(0));
                            }
                            b23 = (@:privateAccess ctxOut26.b);
                            pos23 = (@:privateAccess ctxOut26.pos);
                            @:privateAccess ctxOut26.pos = pos23 + 1;
                            b23[pos23] = 128;
                            ctxOut27 = ctx.out;
                            if ((@:privateAccess ctxOut27.size) < (@:privateAccess ctxOut27.pos) + 4) {
                                (@:privateAccess ctxOut27.__expand(0));
                            }
                            (@:privateAccess ctxOut27.b).setI32((@:privateAccess ctxOut27.pos), var273);
                            @:privateAccess ctxOut27.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                    }
                case PreciousLoot(enumParam713):
                    k = enumParam713;
                    ctxOut28 = ctx.out;
                    if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                        (@:privateAccess ctxOut28.__expand(0));
                    }
                    b24 = (@:privateAccess ctxOut28.b);
                    pos24 = (@:privateAccess ctxOut28.pos);
                    @:privateAccess ctxOut28.pos = pos24 + 1;
                    b24[pos24] = 7;
                    if (k == null) {
                        ctxOut29 = ctx.out;
                        if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                            (@:privateAccess ctxOut29.__expand(0));
                        }
                        b25 = (@:privateAccess ctxOut29.b);
                        pos25 = (@:privateAccess ctxOut29.pos);
                        @:privateAccess ctxOut29.pos = pos25 + 1;
                        b25[pos25] = 0;
                    } else {
                        ofString7 = haxe.io.Bytes.ofString(k, null);
                        var330 = ofString7.length + 1;
                        if (var330 >= 0 && var330 < 128) {
                            ctxOut30 = ctx.out;
                            if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                                (@:privateAccess ctxOut30.__expand(0));
                            }
                            b26 = (@:privateAccess ctxOut30.b);
                            pos26 = (@:privateAccess ctxOut30.pos);
                            @:privateAccess ctxOut30.pos = pos26 + 1;
                            b26[pos26] = var330;
                        } else {
                            ctxOut31 = ctx.out;
                            if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                                (@:privateAccess ctxOut31.__expand(0));
                            }
                            b27 = (@:privateAccess ctxOut31.b);
                            pos27 = (@:privateAccess ctxOut31.pos);
                            @:privateAccess ctxOut31.pos = pos27 + 1;
                            b27[pos27] = 128;
                            ctxOut32 = ctx.out;
                            if ((@:privateAccess ctxOut32.size) < (@:privateAccess ctxOut32.pos) + 4) {
                                (@:privateAccess ctxOut32.__expand(0));
                            }
                            (@:privateAccess ctxOut32.b).setI32((@:privateAccess ctxOut32.pos), var330);
                            @:privateAccess ctxOut32.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                    }
                case Meta(enumParam714):
                    k = enumParam714;
                    ctxOut33 = ctx.out;
                    if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                        (@:privateAccess ctxOut33.__expand(0));
                    }
                    b28 = (@:privateAccess ctxOut33.b);
                    pos28 = (@:privateAccess ctxOut33.pos);
                    @:privateAccess ctxOut33.pos = pos28 + 1;
                    b28[pos28] = 8;
                    if (k == null) {
                        ctxOut34 = ctx.out;
                        if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                            (@:privateAccess ctxOut34.__expand(0));
                        }
                        b29 = (@:privateAccess ctxOut34.b);
                        pos29 = (@:privateAccess ctxOut34.pos);
                        @:privateAccess ctxOut34.pos = pos29 + 1;
                        b29[pos29] = 0;
                    } else {
                        ofString8 = haxe.io.Bytes.ofString(k, null);
                        var387 = ofString8.length + 1;
                        if (var387 >= 0 && var387 < 128) {
                            ctxOut35 = ctx.out;
                            if ((@:privateAccess ctxOut35.pos) == (@:privateAccess ctxOut35.size)) {
                                (@:privateAccess ctxOut35.__expand(0));
                            }
                            b30 = (@:privateAccess ctxOut35.b);
                            pos30 = (@:privateAccess ctxOut35.pos);
                            @:privateAccess ctxOut35.pos = pos30 + 1;
                            b30[pos30] = var387;
                        } else {
                            ctxOut36 = ctx.out;
                            if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                                (@:privateAccess ctxOut36.__expand(0));
                            }
                            b31 = (@:privateAccess ctxOut36.b);
                            pos31 = (@:privateAccess ctxOut36.pos);
                            @:privateAccess ctxOut36.pos = pos31 + 1;
                            b31[pos31] = 128;
                            ctxOut37 = ctx.out;
                            if ((@:privateAccess ctxOut37.size) < (@:privateAccess ctxOut37.pos) + 4) {
                                (@:privateAccess ctxOut37.__expand(0));
                            }
                            (@:privateAccess ctxOut37.b).setI32((@:privateAccess ctxOut37.pos), var387);
                            @:privateAccess ctxOut37.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                    }
                case Perk(enumParam715):
                    k = enumParam715;
                    ctxOut38 = ctx.out;
                    if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                        (@:privateAccess ctxOut38.__expand(0));
                    }
                    b32 = (@:privateAccess ctxOut38.b);
                    pos32 = (@:privateAccess ctxOut38.pos);
                    @:privateAccess ctxOut38.pos = pos32 + 1;
                    b32[pos32] = 9;
                    if (k == null) {
                        ctxOut39 = ctx.out;
                        if ((@:privateAccess ctxOut39.pos) == (@:privateAccess ctxOut39.size)) {
                            (@:privateAccess ctxOut39.__expand(0));
                        }
                        b33 = (@:privateAccess ctxOut39.b);
                        pos33 = (@:privateAccess ctxOut39.pos);
                        @:privateAccess ctxOut39.pos = pos33 + 1;
                        b33[pos33] = 0;
                    } else {
                        ofString9 = haxe.io.Bytes.ofString(k, null);
                        var444 = ofString9.length + 1;
                        if (var444 >= 0 && var444 < 128) {
                            ctxOut40 = ctx.out;
                            if ((@:privateAccess ctxOut40.pos) == (@:privateAccess ctxOut40.size)) {
                                (@:privateAccess ctxOut40.__expand(0));
                            }
                            b34 = (@:privateAccess ctxOut40.b);
                            pos34 = (@:privateAccess ctxOut40.pos);
                            @:privateAccess ctxOut40.pos = pos34 + 1;
                            b34[pos34] = var444;
                        } else {
                            ctxOut41 = ctx.out;
                            if ((@:privateAccess ctxOut41.pos) == (@:privateAccess ctxOut41.size)) {
                                (@:privateAccess ctxOut41.__expand(0));
                            }
                            b35 = (@:privateAccess ctxOut41.b);
                            pos35 = (@:privateAccess ctxOut41.pos);
                            @:privateAccess ctxOut41.pos = pos35 + 1;
                            b35[pos35] = 128;
                            ctxOut42 = ctx.out;
                            if ((@:privateAccess ctxOut42.size) < (@:privateAccess ctxOut42.pos) + 4) {
                                (@:privateAccess ctxOut42.__expand(0));
                            }
                            (@:privateAccess ctxOut42.b).setI32((@:privateAccess ctxOut42.pos), var444);
                            @:privateAccess ctxOut42.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                    }
                case Skin(enumParam716):
                    k = enumParam716;
                    ctxOut43 = ctx.out;
                    if ((@:privateAccess ctxOut43.pos) == (@:privateAccess ctxOut43.size)) {
                        (@:privateAccess ctxOut43.__expand(0));
                    }
                    b36 = (@:privateAccess ctxOut43.b);
                    pos36 = (@:privateAccess ctxOut43.pos);
                    @:privateAccess ctxOut43.pos = pos36 + 1;
                    b36[pos36] = 10;
                    if (k == null) {
                        ctxOut44 = ctx.out;
                        if ((@:privateAccess ctxOut44.pos) == (@:privateAccess ctxOut44.size)) {
                            (@:privateAccess ctxOut44.__expand(0));
                        }
                        b37 = (@:privateAccess ctxOut44.b);
                        pos37 = (@:privateAccess ctxOut44.pos);
                        @:privateAccess ctxOut44.pos = pos37 + 1;
                        b37[pos37] = 0;
                    } else {
                        ofString10 = haxe.io.Bytes.ofString(k, null);
                        var501 = ofString10.length + 1;
                        if (var501 >= 0 && var501 < 128) {
                            ctxOut45 = ctx.out;
                            if ((@:privateAccess ctxOut45.pos) == (@:privateAccess ctxOut45.size)) {
                                (@:privateAccess ctxOut45.__expand(0));
                            }
                            b38 = (@:privateAccess ctxOut45.b);
                            pos38 = (@:privateAccess ctxOut45.pos);
                            @:privateAccess ctxOut45.pos = pos38 + 1;
                            b38[pos38] = var501;
                        } else {
                            ctxOut46 = ctx.out;
                            if ((@:privateAccess ctxOut46.pos) == (@:privateAccess ctxOut46.size)) {
                                (@:privateAccess ctxOut46.__expand(0));
                            }
                            b39 = (@:privateAccess ctxOut46.b);
                            pos39 = (@:privateAccess ctxOut46.pos);
                            @:privateAccess ctxOut46.pos = pos39 + 1;
                            b39[pos39] = 128;
                            ctxOut47 = ctx.out;
                            if ((@:privateAccess ctxOut47.size) < (@:privateAccess ctxOut47.pos) + 4) {
                                (@:privateAccess ctxOut47.__expand(0));
                            }
                            (@:privateAccess ctxOut47.b).setI32((@:privateAccess ctxOut47.pos), var501);
                            @:privateAccess ctxOut47.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString10.b), 0, ofString10.length));
                    }
                case Head(enumParam717):
                    k = enumParam717;
                    ctxOut48 = ctx.out;
                    if ((@:privateAccess ctxOut48.pos) == (@:privateAccess ctxOut48.size)) {
                        (@:privateAccess ctxOut48.__expand(0));
                    }
                    b40 = (@:privateAccess ctxOut48.b);
                    pos40 = (@:privateAccess ctxOut48.pos);
                    @:privateAccess ctxOut48.pos = pos40 + 1;
                    b40[pos40] = 11;
                    if (k == null) {
                        ctxOut49 = ctx.out;
                        if ((@:privateAccess ctxOut49.pos) == (@:privateAccess ctxOut49.size)) {
                            (@:privateAccess ctxOut49.__expand(0));
                        }
                        b41 = (@:privateAccess ctxOut49.b);
                        pos41 = (@:privateAccess ctxOut49.pos);
                        @:privateAccess ctxOut49.pos = pos41 + 1;
                        b41[pos41] = 0;
                    } else {
                        ofString11 = haxe.io.Bytes.ofString(k, null);
                        var558 = ofString11.length + 1;
                        if (var558 >= 0 && var558 < 128) {
                            ctxOut50 = ctx.out;
                            if ((@:privateAccess ctxOut50.pos) == (@:privateAccess ctxOut50.size)) {
                                (@:privateAccess ctxOut50.__expand(0));
                            }
                            b42 = (@:privateAccess ctxOut50.b);
                            pos42 = (@:privateAccess ctxOut50.pos);
                            @:privateAccess ctxOut50.pos = pos42 + 1;
                            b42[pos42] = var558;
                        } else {
                            ctxOut51 = ctx.out;
                            if ((@:privateAccess ctxOut51.pos) == (@:privateAccess ctxOut51.size)) {
                                (@:privateAccess ctxOut51.__expand(0));
                            }
                            b43 = (@:privateAccess ctxOut51.b);
                            pos43 = (@:privateAccess ctxOut51.pos);
                            @:privateAccess ctxOut51.pos = pos43 + 1;
                            b43[pos43] = 128;
                            ctxOut52 = ctx.out;
                            if ((@:privateAccess ctxOut52.size) < (@:privateAccess ctxOut52.pos) + 4) {
                                (@:privateAccess ctxOut52.__expand(0));
                            }
                            (@:privateAccess ctxOut52.b).setI32((@:privateAccess ctxOut52.pos), var558);
                            @:privateAccess ctxOut52.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString11.b), 0, ofString11.length));
                    }
                case Aspect(enumParam718):
                    k = enumParam718;
                    ctxOut53 = ctx.out;
                    if ((@:privateAccess ctxOut53.pos) == (@:privateAccess ctxOut53.size)) {
                        (@:privateAccess ctxOut53.__expand(0));
                    }
                    b44 = (@:privateAccess ctxOut53.b);
                    pos44 = (@:privateAccess ctxOut53.pos);
                    @:privateAccess ctxOut53.pos = pos44 + 1;
                    b44[pos44] = 12;
                    if (k == null) {
                        ctxOut54 = ctx.out;
                        if ((@:privateAccess ctxOut54.pos) == (@:privateAccess ctxOut54.size)) {
                            (@:privateAccess ctxOut54.__expand(0));
                        }
                        b45 = (@:privateAccess ctxOut54.b);
                        pos45 = (@:privateAccess ctxOut54.pos);
                        @:privateAccess ctxOut54.pos = pos45 + 1;
                        b45[pos45] = 0;
                    } else {
                        ofString12 = haxe.io.Bytes.ofString(k, null);
                        var615 = ofString12.length + 1;
                        if (var615 >= 0 && var615 < 128) {
                            ctxOut55 = ctx.out;
                            if ((@:privateAccess ctxOut55.pos) == (@:privateAccess ctxOut55.size)) {
                                (@:privateAccess ctxOut55.__expand(0));
                            }
                            b46 = (@:privateAccess ctxOut55.b);
                            pos46 = (@:privateAccess ctxOut55.pos);
                            @:privateAccess ctxOut55.pos = pos46 + 1;
                            b46[pos46] = var615;
                        } else {
                            ctxOut56 = ctx.out;
                            if ((@:privateAccess ctxOut56.pos) == (@:privateAccess ctxOut56.size)) {
                                (@:privateAccess ctxOut56.__expand(0));
                            }
                            b47 = (@:privateAccess ctxOut56.b);
                            pos47 = (@:privateAccess ctxOut56.pos);
                            @:privateAccess ctxOut56.pos = pos47 + 1;
                            b47[pos47] = 128;
                            ctxOut57 = ctx.out;
                            if ((@:privateAccess ctxOut57.size) < (@:privateAccess ctxOut57.pos) + 4) {
                                (@:privateAccess ctxOut57.__expand(0));
                            }
                            (@:privateAccess ctxOut57.b).setI32((@:privateAccess ctxOut57.pos), var615);
                            @:privateAccess ctxOut57.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString12.b), 0, ofString12.length));
                    }
                case BossRushStatueUnlock(enumParam719):
                    k = enumParam719;
                    ctxOut58 = ctx.out;
                    if ((@:privateAccess ctxOut58.pos) == (@:privateAccess ctxOut58.size)) {
                        (@:privateAccess ctxOut58.__expand(0));
                    }
                    b48 = (@:privateAccess ctxOut58.b);
                    pos48 = (@:privateAccess ctxOut58.pos);
                    @:privateAccess ctxOut58.pos = pos48 + 1;
                    b48[pos48] = 13;
                    if (k == null) {
                        ctxOut59 = ctx.out;
                        if ((@:privateAccess ctxOut59.pos) == (@:privateAccess ctxOut59.size)) {
                            (@:privateAccess ctxOut59.__expand(0));
                        }
                        b49 = (@:privateAccess ctxOut59.b);
                        pos49 = (@:privateAccess ctxOut59.pos);
                        @:privateAccess ctxOut59.pos = pos49 + 1;
                        b49[pos49] = 0;
                    } else {
                        ofString13 = haxe.io.Bytes.ofString(k, null);
                        var672 = ofString13.length + 1;
                        if (var672 >= 0 && var672 < 128) {
                            ctxOut60 = ctx.out;
                            if ((@:privateAccess ctxOut60.pos) == (@:privateAccess ctxOut60.size)) {
                                (@:privateAccess ctxOut60.__expand(0));
                            }
                            b50 = (@:privateAccess ctxOut60.b);
                            pos50 = (@:privateAccess ctxOut60.pos);
                            @:privateAccess ctxOut60.pos = pos50 + 1;
                            b50[pos50] = var672;
                        } else {
                            ctxOut61 = ctx.out;
                            if ((@:privateAccess ctxOut61.pos) == (@:privateAccess ctxOut61.size)) {
                                (@:privateAccess ctxOut61.__expand(0));
                            }
                            b51 = (@:privateAccess ctxOut61.b);
                            pos51 = (@:privateAccess ctxOut61.pos);
                            @:privateAccess ctxOut61.pos = pos51 + 1;
                            b51[pos51] = 128;
                            ctxOut62 = ctx.out;
                            if ((@:privateAccess ctxOut62.size) < (@:privateAccess ctxOut62.pos) + 4) {
                                (@:privateAccess ctxOut62.__expand(0));
                            }
                            (@:privateAccess ctxOut62.b).setI32((@:privateAccess ctxOut62.pos), var672);
                            @:privateAccess ctxOut62.pos += 4;
                        }
                        (@:privateAccess ctx.out.__add((@:privateAccess ofString13.b), 0, ofString13.length));
                    }
            }
        }
    }
}

class Tool_vote_VoteAffixType {
    public static function doUnserialize(ctx: hxbit.Serializer): tool.vote.VoteAffixType {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return tool.vote.VoteAffixType.Affix;
            case 2:
                return tool.vote.VoteAffixType.Tier;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: tool.vote.VoteAffixType): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Affix:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Tier:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
            }
        }
    }
}

class CollisionMode {
    public static function doUnserialize(ctx: hxbit.Serializer): std.CollisionMode {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return std.CollisionMode.Normal;
            case 2:
                return std.CollisionMode.All;
            case 3:
                return std.CollisionMode.None;
            case 4:
                return std.CollisionMode.Ladder;
            case 5:
                return std.CollisionMode.Pully;
            case 6:
                return std.CollisionMode.WallGrab;
            case 7:
                return std.CollisionMode.IgnoreOneWay;
            case 8:
                return std.CollisionMode.IgnoreWalls;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.CollisionMode): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Normal:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case All:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case None:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Ladder:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case Pully:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case WallGrab:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case IgnoreOneWay:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case IgnoreWalls:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
            }
        }
    }
}

class LinkType {
    public static function doUnserialize(ctx: hxbit.Serializer): std.LinkType {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return std.LinkType.Walk;
            case 2:
                return std.LinkType.CrossDoor;
            case 3:
                return std.LinkType.NarrowWalk;
            case 4:
                return std.LinkType.Fall;
            case 5:
                return std.LinkType.HighFall;
            case 6:
                return std.LinkType.Jump;
            case 7:
                return std.LinkType.HorizontalJump;
            case 8:
                return std.LinkType.HighJump;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.LinkType): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Walk:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case CrossDoor:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case NarrowWalk:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Fall:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case HighFall:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case Jump:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case HorizontalJump:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case HighJump:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
            }
        }
    }
}

class NpcId {
    public static function doUnserialize(ctx: hxbit.Serializer): std.NpcId {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return std.NpcId.Knight;
            case 2:
                return std.NpcId.Scribe;
            case 3:
                return std.NpcId.Collector;
            case 4:
                return std.NpcId.Docker;
            case 5:
                return std.NpcId.PlagueDoctor;
            case 6:
                return std.NpcId.SewerCreature;
            case 7:
                return std.NpcId.CryptDemon;
            case 8:
                return std.NpcId.Sign;
            case 9:
                return std.NpcId.Berserk;
            case 10:
                return std.NpcId.ScoringGuy;
            case 11:
                return std.NpcId.InternMerchant;
            case 12:
                return std.NpcId.Blacksmith;
            case 13:
                return std.NpcId.PerkMaster;
            case 14:
                return std.NpcId.SmallBlacksmith;
            case 15:
                return std.NpcId.ChallengeGuy;
            case 16:
                return std.NpcId.Tailor;
            case 17:
                return std.NpcId.GlitchedKnight;
            case 18:
                return std.NpcId.TickPriest;
            case 19:
                return std.NpcId.CollectorIntern;
            case 20:
                return std.NpcId.TrainingKnight;
            case 21:
                return std.NpcId.TrainingKnightBoss;
            case 22:
                return std.NpcId.AspectMaster;
            case 23:
                return std.NpcId.Fisherfish;
            case 24:
                return std.NpcId.Banker;
            case 25:
                return std.NpcId.PiggyBankKid;
            case 26:
                return std.NpcId.GuillainLibrarian;
            case 27:
                return std.NpcId.GuillainMimic;
            case 28:
                return std.NpcId.GuillainHidden;
            case 29:
                return std.NpcId.SoulKnightBug;
            case 30:
                return std.NpcId.BossRushNPC;
            case 31:
                return std.NpcId.Architect;
            case 32:
                return std.NpcId.SlayTheSpireNeow;
            case 33:
                return std.NpcId.AlucardNpc;
            case 34:
                return std.NpcId.RichterNpc;
            case 35:
                return std.NpcId.CollectorShanoa;
            case 36:
                return std.NpcId.Maria;
            case 37:
                return std.NpcId.TailorDaughter;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.NpcId): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ctxOut5: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var ctxOut6: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var ctxOut7: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ctxOut8: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ctxOut9: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var ctxOut10: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var ctxOut11: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ctxOut12: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var ctxOut13: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ctxOut14: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ctxOut15: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var ctxOut16: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ctxOut17: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var ctxOut18: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var ctxOut19: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ctxOut20: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var ctxOut21: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ctxOut22: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var ctxOut23: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var ctxOut24: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ctxOut25: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var ctxOut26: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var ctxOut27: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ctxOut28: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var ctxOut29: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var ctxOut30: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var ctxOut31: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var ctxOut32: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var ctxOut33: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var ctxOut34: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ctxOut35: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var ctxOut36: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var ctxOut37: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ctxOut38: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Knight:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Scribe:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Collector:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
                case Docker:
                    ctxOut5 = ctx.out;
                    if ((@:privateAccess ctxOut5.pos) == (@:privateAccess ctxOut5.size)) {
                        (@:privateAccess ctxOut5.__expand(0));
                    }
                    b6 = (@:privateAccess ctxOut5.b);
                    pos6 = (@:privateAccess ctxOut5.pos);
                    @:privateAccess ctxOut5.pos = pos6 + 1;
                    b6[pos6] = 4;
                case PlagueDoctor:
                    ctxOut6 = ctx.out;
                    if ((@:privateAccess ctxOut6.pos) == (@:privateAccess ctxOut6.size)) {
                        (@:privateAccess ctxOut6.__expand(0));
                    }
                    b7 = (@:privateAccess ctxOut6.b);
                    pos7 = (@:privateAccess ctxOut6.pos);
                    @:privateAccess ctxOut6.pos = pos7 + 1;
                    b7[pos7] = 5;
                case SewerCreature:
                    ctxOut7 = ctx.out;
                    if ((@:privateAccess ctxOut7.pos) == (@:privateAccess ctxOut7.size)) {
                        (@:privateAccess ctxOut7.__expand(0));
                    }
                    b8 = (@:privateAccess ctxOut7.b);
                    pos8 = (@:privateAccess ctxOut7.pos);
                    @:privateAccess ctxOut7.pos = pos8 + 1;
                    b8[pos8] = 6;
                case CryptDemon:
                    ctxOut8 = ctx.out;
                    if ((@:privateAccess ctxOut8.pos) == (@:privateAccess ctxOut8.size)) {
                        (@:privateAccess ctxOut8.__expand(0));
                    }
                    b9 = (@:privateAccess ctxOut8.b);
                    pos9 = (@:privateAccess ctxOut8.pos);
                    @:privateAccess ctxOut8.pos = pos9 + 1;
                    b9[pos9] = 7;
                case Sign:
                    ctxOut9 = ctx.out;
                    if ((@:privateAccess ctxOut9.pos) == (@:privateAccess ctxOut9.size)) {
                        (@:privateAccess ctxOut9.__expand(0));
                    }
                    b10 = (@:privateAccess ctxOut9.b);
                    pos10 = (@:privateAccess ctxOut9.pos);
                    @:privateAccess ctxOut9.pos = pos10 + 1;
                    b10[pos10] = 8;
                case Berserk:
                    ctxOut10 = ctx.out;
                    if ((@:privateAccess ctxOut10.pos) == (@:privateAccess ctxOut10.size)) {
                        (@:privateAccess ctxOut10.__expand(0));
                    }
                    b11 = (@:privateAccess ctxOut10.b);
                    pos11 = (@:privateAccess ctxOut10.pos);
                    @:privateAccess ctxOut10.pos = pos11 + 1;
                    b11[pos11] = 9;
                case ScoringGuy:
                    ctxOut11 = ctx.out;
                    if ((@:privateAccess ctxOut11.pos) == (@:privateAccess ctxOut11.size)) {
                        (@:privateAccess ctxOut11.__expand(0));
                    }
                    b12 = (@:privateAccess ctxOut11.b);
                    pos12 = (@:privateAccess ctxOut11.pos);
                    @:privateAccess ctxOut11.pos = pos12 + 1;
                    b12[pos12] = 10;
                case InternMerchant:
                    ctxOut12 = ctx.out;
                    if ((@:privateAccess ctxOut12.pos) == (@:privateAccess ctxOut12.size)) {
                        (@:privateAccess ctxOut12.__expand(0));
                    }
                    b13 = (@:privateAccess ctxOut12.b);
                    pos13 = (@:privateAccess ctxOut12.pos);
                    @:privateAccess ctxOut12.pos = pos13 + 1;
                    b13[pos13] = 11;
                case Blacksmith:
                    ctxOut13 = ctx.out;
                    if ((@:privateAccess ctxOut13.pos) == (@:privateAccess ctxOut13.size)) {
                        (@:privateAccess ctxOut13.__expand(0));
                    }
                    b14 = (@:privateAccess ctxOut13.b);
                    pos14 = (@:privateAccess ctxOut13.pos);
                    @:privateAccess ctxOut13.pos = pos14 + 1;
                    b14[pos14] = 12;
                case PerkMaster:
                    ctxOut14 = ctx.out;
                    if ((@:privateAccess ctxOut14.pos) == (@:privateAccess ctxOut14.size)) {
                        (@:privateAccess ctxOut14.__expand(0));
                    }
                    b15 = (@:privateAccess ctxOut14.b);
                    pos15 = (@:privateAccess ctxOut14.pos);
                    @:privateAccess ctxOut14.pos = pos15 + 1;
                    b15[pos15] = 13;
                case SmallBlacksmith:
                    ctxOut15 = ctx.out;
                    if ((@:privateAccess ctxOut15.pos) == (@:privateAccess ctxOut15.size)) {
                        (@:privateAccess ctxOut15.__expand(0));
                    }
                    b16 = (@:privateAccess ctxOut15.b);
                    pos16 = (@:privateAccess ctxOut15.pos);
                    @:privateAccess ctxOut15.pos = pos16 + 1;
                    b16[pos16] = 14;
                case ChallengeGuy:
                    ctxOut16 = ctx.out;
                    if ((@:privateAccess ctxOut16.pos) == (@:privateAccess ctxOut16.size)) {
                        (@:privateAccess ctxOut16.__expand(0));
                    }
                    b17 = (@:privateAccess ctxOut16.b);
                    pos17 = (@:privateAccess ctxOut16.pos);
                    @:privateAccess ctxOut16.pos = pos17 + 1;
                    b17[pos17] = 15;
                case Tailor:
                    ctxOut17 = ctx.out;
                    if ((@:privateAccess ctxOut17.pos) == (@:privateAccess ctxOut17.size)) {
                        (@:privateAccess ctxOut17.__expand(0));
                    }
                    b18 = (@:privateAccess ctxOut17.b);
                    pos18 = (@:privateAccess ctxOut17.pos);
                    @:privateAccess ctxOut17.pos = pos18 + 1;
                    b18[pos18] = 16;
                case GlitchedKnight:
                    ctxOut18 = ctx.out;
                    if ((@:privateAccess ctxOut18.pos) == (@:privateAccess ctxOut18.size)) {
                        (@:privateAccess ctxOut18.__expand(0));
                    }
                    b19 = (@:privateAccess ctxOut18.b);
                    pos19 = (@:privateAccess ctxOut18.pos);
                    @:privateAccess ctxOut18.pos = pos19 + 1;
                    b19[pos19] = 17;
                case TickPriest:
                    ctxOut19 = ctx.out;
                    if ((@:privateAccess ctxOut19.pos) == (@:privateAccess ctxOut19.size)) {
                        (@:privateAccess ctxOut19.__expand(0));
                    }
                    b20 = (@:privateAccess ctxOut19.b);
                    pos20 = (@:privateAccess ctxOut19.pos);
                    @:privateAccess ctxOut19.pos = pos20 + 1;
                    b20[pos20] = 18;
                case CollectorIntern:
                    ctxOut20 = ctx.out;
                    if ((@:privateAccess ctxOut20.pos) == (@:privateAccess ctxOut20.size)) {
                        (@:privateAccess ctxOut20.__expand(0));
                    }
                    b21 = (@:privateAccess ctxOut20.b);
                    pos21 = (@:privateAccess ctxOut20.pos);
                    @:privateAccess ctxOut20.pos = pos21 + 1;
                    b21[pos21] = 19;
                case TrainingKnight:
                    ctxOut21 = ctx.out;
                    if ((@:privateAccess ctxOut21.pos) == (@:privateAccess ctxOut21.size)) {
                        (@:privateAccess ctxOut21.__expand(0));
                    }
                    b22 = (@:privateAccess ctxOut21.b);
                    pos22 = (@:privateAccess ctxOut21.pos);
                    @:privateAccess ctxOut21.pos = pos22 + 1;
                    b22[pos22] = 20;
                case TrainingKnightBoss:
                    ctxOut22 = ctx.out;
                    if ((@:privateAccess ctxOut22.pos) == (@:privateAccess ctxOut22.size)) {
                        (@:privateAccess ctxOut22.__expand(0));
                    }
                    b23 = (@:privateAccess ctxOut22.b);
                    pos23 = (@:privateAccess ctxOut22.pos);
                    @:privateAccess ctxOut22.pos = pos23 + 1;
                    b23[pos23] = 21;
                case AspectMaster:
                    ctxOut23 = ctx.out;
                    if ((@:privateAccess ctxOut23.pos) == (@:privateAccess ctxOut23.size)) {
                        (@:privateAccess ctxOut23.__expand(0));
                    }
                    b24 = (@:privateAccess ctxOut23.b);
                    pos24 = (@:privateAccess ctxOut23.pos);
                    @:privateAccess ctxOut23.pos = pos24 + 1;
                    b24[pos24] = 22;
                case Fisherfish:
                    ctxOut24 = ctx.out;
                    if ((@:privateAccess ctxOut24.pos) == (@:privateAccess ctxOut24.size)) {
                        (@:privateAccess ctxOut24.__expand(0));
                    }
                    b25 = (@:privateAccess ctxOut24.b);
                    pos25 = (@:privateAccess ctxOut24.pos);
                    @:privateAccess ctxOut24.pos = pos25 + 1;
                    b25[pos25] = 23;
                case Banker:
                    ctxOut25 = ctx.out;
                    if ((@:privateAccess ctxOut25.pos) == (@:privateAccess ctxOut25.size)) {
                        (@:privateAccess ctxOut25.__expand(0));
                    }
                    b26 = (@:privateAccess ctxOut25.b);
                    pos26 = (@:privateAccess ctxOut25.pos);
                    @:privateAccess ctxOut25.pos = pos26 + 1;
                    b26[pos26] = 24;
                case PiggyBankKid:
                    ctxOut26 = ctx.out;
                    if ((@:privateAccess ctxOut26.pos) == (@:privateAccess ctxOut26.size)) {
                        (@:privateAccess ctxOut26.__expand(0));
                    }
                    b27 = (@:privateAccess ctxOut26.b);
                    pos27 = (@:privateAccess ctxOut26.pos);
                    @:privateAccess ctxOut26.pos = pos27 + 1;
                    b27[pos27] = 25;
                case GuillainLibrarian:
                    ctxOut27 = ctx.out;
                    if ((@:privateAccess ctxOut27.pos) == (@:privateAccess ctxOut27.size)) {
                        (@:privateAccess ctxOut27.__expand(0));
                    }
                    b28 = (@:privateAccess ctxOut27.b);
                    pos28 = (@:privateAccess ctxOut27.pos);
                    @:privateAccess ctxOut27.pos = pos28 + 1;
                    b28[pos28] = 26;
                case GuillainMimic:
                    ctxOut28 = ctx.out;
                    if ((@:privateAccess ctxOut28.pos) == (@:privateAccess ctxOut28.size)) {
                        (@:privateAccess ctxOut28.__expand(0));
                    }
                    b29 = (@:privateAccess ctxOut28.b);
                    pos29 = (@:privateAccess ctxOut28.pos);
                    @:privateAccess ctxOut28.pos = pos29 + 1;
                    b29[pos29] = 27;
                case GuillainHidden:
                    ctxOut29 = ctx.out;
                    if ((@:privateAccess ctxOut29.pos) == (@:privateAccess ctxOut29.size)) {
                        (@:privateAccess ctxOut29.__expand(0));
                    }
                    b30 = (@:privateAccess ctxOut29.b);
                    pos30 = (@:privateAccess ctxOut29.pos);
                    @:privateAccess ctxOut29.pos = pos30 + 1;
                    b30[pos30] = 28;
                case SoulKnightBug:
                    ctxOut30 = ctx.out;
                    if ((@:privateAccess ctxOut30.pos) == (@:privateAccess ctxOut30.size)) {
                        (@:privateAccess ctxOut30.__expand(0));
                    }
                    b31 = (@:privateAccess ctxOut30.b);
                    pos31 = (@:privateAccess ctxOut30.pos);
                    @:privateAccess ctxOut30.pos = pos31 + 1;
                    b31[pos31] = 29;
                case BossRushNPC:
                    ctxOut31 = ctx.out;
                    if ((@:privateAccess ctxOut31.pos) == (@:privateAccess ctxOut31.size)) {
                        (@:privateAccess ctxOut31.__expand(0));
                    }
                    b32 = (@:privateAccess ctxOut31.b);
                    pos32 = (@:privateAccess ctxOut31.pos);
                    @:privateAccess ctxOut31.pos = pos32 + 1;
                    b32[pos32] = 30;
                case Architect:
                    ctxOut32 = ctx.out;
                    if ((@:privateAccess ctxOut32.pos) == (@:privateAccess ctxOut32.size)) {
                        (@:privateAccess ctxOut32.__expand(0));
                    }
                    b33 = (@:privateAccess ctxOut32.b);
                    pos33 = (@:privateAccess ctxOut32.pos);
                    @:privateAccess ctxOut32.pos = pos33 + 1;
                    b33[pos33] = 31;
                case SlayTheSpireNeow:
                    ctxOut33 = ctx.out;
                    if ((@:privateAccess ctxOut33.pos) == (@:privateAccess ctxOut33.size)) {
                        (@:privateAccess ctxOut33.__expand(0));
                    }
                    b34 = (@:privateAccess ctxOut33.b);
                    pos34 = (@:privateAccess ctxOut33.pos);
                    @:privateAccess ctxOut33.pos = pos34 + 1;
                    b34[pos34] = 32;
                case AlucardNpc:
                    ctxOut34 = ctx.out;
                    if ((@:privateAccess ctxOut34.pos) == (@:privateAccess ctxOut34.size)) {
                        (@:privateAccess ctxOut34.__expand(0));
                    }
                    b35 = (@:privateAccess ctxOut34.b);
                    pos35 = (@:privateAccess ctxOut34.pos);
                    @:privateAccess ctxOut34.pos = pos35 + 1;
                    b35[pos35] = 33;
                case RichterNpc:
                    ctxOut35 = ctx.out;
                    if ((@:privateAccess ctxOut35.pos) == (@:privateAccess ctxOut35.size)) {
                        (@:privateAccess ctxOut35.__expand(0));
                    }
                    b36 = (@:privateAccess ctxOut35.b);
                    pos36 = (@:privateAccess ctxOut35.pos);
                    @:privateAccess ctxOut35.pos = pos36 + 1;
                    b36[pos36] = 34;
                case CollectorShanoa:
                    ctxOut36 = ctx.out;
                    if ((@:privateAccess ctxOut36.pos) == (@:privateAccess ctxOut36.size)) {
                        (@:privateAccess ctxOut36.__expand(0));
                    }
                    b37 = (@:privateAccess ctxOut36.b);
                    pos37 = (@:privateAccess ctxOut36.pos);
                    @:privateAccess ctxOut36.pos = pos37 + 1;
                    b37[pos37] = 35;
                case Maria:
                    ctxOut37 = ctx.out;
                    if ((@:privateAccess ctxOut37.pos) == (@:privateAccess ctxOut37.size)) {
                        (@:privateAccess ctxOut37.__expand(0));
                    }
                    b38 = (@:privateAccess ctxOut37.b);
                    pos38 = (@:privateAccess ctxOut37.pos);
                    @:privateAccess ctxOut37.pos = pos38 + 1;
                    b38[pos38] = 36;
                case TailorDaughter:
                    ctxOut38 = ctx.out;
                    if ((@:privateAccess ctxOut38.pos) == (@:privateAccess ctxOut38.size)) {
                        (@:privateAccess ctxOut38.__expand(0));
                    }
                    b39 = (@:privateAccess ctxOut38.b);
                    pos39 = (@:privateAccess ctxOut38.pos);
                    @:privateAccess ctxOut38.pos = pos39 + 1;
                    b39[pos39] = 37;
            }
        }
    }
}

class Triggerability {
    public static function doUnserialize(ctx: hxbit.Serializer): std.Triggerability {
        var ctxInput: haxe.io.Bytes = ctx.input;
        var ctxInPos: Int = ctx.inPos;
        var var3: Int = ctxInPos;
        ctx.inPos = ctxInPos + 1;
        var b: Int = ctxInput.get(ctxInPos);
        if (b == 0) {
            return null;
        }
        switch (b) {
            case 1:
                return std.Triggerability.Never;
            case 2:
                return std.Triggerability.Once;
            case 3:
                return std.Triggerability.Always;
            default:
                throw "Invalid enum index " + b;
        }
    }

    public static function doSerialize(ctx: hxbit.Serializer, v: std.Triggerability): Void {
        var ctxOut2: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var ctxOut3: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var ctxOut4: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        if (v == null) {
            var ctxOut: haxe.io.BytesBuffer = ctx.out;
            if ((@:privateAccess ctxOut.pos) == (@:privateAccess ctxOut.size)) {
                (@:privateAccess ctxOut.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess ctxOut.b);
            var pos2: Int = (@:privateAccess ctxOut.pos);
            @:privateAccess ctxOut.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            switch (v) {
                case Never:
                    ctxOut2 = ctx.out;
                    if ((@:privateAccess ctxOut2.pos) == (@:privateAccess ctxOut2.size)) {
                        (@:privateAccess ctxOut2.__expand(0));
                    }
                    b3 = (@:privateAccess ctxOut2.b);
                    pos3 = (@:privateAccess ctxOut2.pos);
                    @:privateAccess ctxOut2.pos = pos3 + 1;
                    b3[pos3] = 1;
                case Once:
                    ctxOut3 = ctx.out;
                    if ((@:privateAccess ctxOut3.pos) == (@:privateAccess ctxOut3.size)) {
                        (@:privateAccess ctxOut3.__expand(0));
                    }
                    b4 = (@:privateAccess ctxOut3.b);
                    pos4 = (@:privateAccess ctxOut3.pos);
                    @:privateAccess ctxOut3.pos = pos4 + 1;
                    b4[pos4] = 2;
                case Always:
                    ctxOut4 = ctx.out;
                    if ((@:privateAccess ctxOut4.pos) == (@:privateAccess ctxOut4.size)) {
                        (@:privateAccess ctxOut4.__expand(0));
                    }
                    b5 = (@:privateAccess ctxOut4.b);
                    pos5 = (@:privateAccess ctxOut4.pos);
                    @:privateAccess ctxOut4.pos = pos5 + 1;
                    b5[pos5] = 3;
            }
        }
    }
}
