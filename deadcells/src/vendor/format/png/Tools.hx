package format.png;

import format.png.Chunk as Pkg_format_png_Chunk;
import format.png.Color as Pkg_format_png_Color;
import format.tools.Deflate as Pkg_format_tools_Deflate;
import format.tools.Inflate as Pkg_format_tools_Inflate;

class Tools {
    public static function build32BGRA(width: Int, height: Int, data: haxe.io.Bytes, level_: Null<Int> = 9): haxe.ds.List<Pkg_format_png_Chunk> {
        var rgba: haxe.io.Bytes = haxe.io.Bytes.alloc(width * height * 4 + height);
        var w: Int = 0;
        var r: Int = 0;
        var y: Int = 0;
        while (y < height) {
            y++;
            var var10: Int = w;
            w++;
            rgba.set(var10, 0);
            var x: Int = 0;
            while (x < width) {
                x++;
                var var13: Int = w;
                w++;
                var get2: Int = data.get(r + 2);
                rgba.set(var13, get2);
                var var26: Int = w;
                w++;
                var get3: Int = data.get(r + 1);
                rgba.set(var26, get3);
                var var30: Int = w;
                w++;
                var get4: Int = data.get(r);
                rgba.set(var30, get4);
                var var32: Int = w;
                w++;
                var get5: Int = data.get(r + 3);
                rgba.set(var32, get5);
                r += 4;
            }
        }
        var l: haxe.ds.List<Pkg_format_png_Chunk> = new haxe.ds.List<Pkg_format_png_Chunk>();
        l.add(Pkg_format_png_Chunk.CHeader({ width: width, height: height, colbits: 8, color: Pkg_format_png_Color.ColTrue(true), interlaced: false }));
        l.add(Pkg_format_png_Chunk.CData(Pkg_format_tools_Deflate.run(rgba, level_)));
        l.add(Pkg_format_png_Chunk.CEnd);
        return l;
    }

    public static function build32ARGB(width: Int, height: Int, data: haxe.io.Bytes, level_: Null<Int> = 9): haxe.ds.List<Pkg_format_png_Chunk> {
        var rgba: haxe.io.Bytes = haxe.io.Bytes.alloc(width * height * 4 + height);
        var w: Int = 0;
        var r: Int = 0;
        var y: Int = 0;
        while (y < height) {
            y++;
            var var10: Int = w;
            w++;
            rgba.set(var10, 0);
            var x: Int = 0;
            while (x < width) {
                x++;
                var var13: Int = w;
                w++;
                var get2: Int = data.get(r + 1);
                rgba.set(var13, get2);
                var var26: Int = w;
                w++;
                var get3: Int = data.get(r + 2);
                rgba.set(var26, get3);
                var var30: Int = w;
                w++;
                var get4: Int = data.get(r + 3);
                rgba.set(var30, get4);
                var var34: Int = w;
                w++;
                var get5: Int = data.get(r);
                rgba.set(var34, get5);
                r += 4;
            }
        }
        var l: haxe.ds.List<Pkg_format_png_Chunk> = new haxe.ds.List<Pkg_format_png_Chunk>();
        l.add(Pkg_format_png_Chunk.CHeader({ width: width, height: height, colbits: 8, color: Pkg_format_png_Color.ColTrue(true), interlaced: false }));
        l.add(Pkg_format_png_Chunk.CData(Pkg_format_tools_Deflate.run(rgba, level_)));
        l.add(Pkg_format_png_Chunk.CEnd);
        return l;
    }

    public static function extract32(d: haxe.ds.List<Pkg_format_png_Chunk>, bytes: haxe.io.Bytes, flipY: Null<Bool>): haxe.io.Bytes {
        var bgra: haxe.io.Bytes;
        var bytesBuffer: haxe.io.BytesBuffer;
        var dataLength: Int;
        var bLength: Int;
        var alpha1: Bool;
        var width: Int;
        var stride: Int;
        var var104: Dynamic;
        var item3: Dynamic;
        var t: Pkg_format_png_Chunk;
        var next3: Dynamic;
        var data1: haxe.io.Bytes;
        var y: Int;
        var var30: Int;
        var f: Int;
        var x1: Int;
        var var35: Int;
        var v: Int;
        var var36: Int;
        var var119: Int;
        var var120: Int;
        var var121: Int;
        var var37: Int;
        var var124: Int;
        var var125: Int;
        var var126: Int;
        var var127: Int;
        var var128: Int;
        var cv: Int;
        var ca: Int;
        var x: Int;
        var var38: Int;
        var get4: Int;
        var var133: Int;
        var var134: Int;
        var var135: Int;
        var var136: Int;
        var get5: Int;
        var var139: Int;
        var var141: Int;
        var get6: Int;
        var var144: Int;
        var var145: Int;
        var var146: Int;
        var var147: Int;
        var stride1: Int;
        var var152: Int;
        var get7: Int;
        var get8: Int;
        var var156: Int;
        var var157: Int;
        var var158: Int;
        var var159: Int;
        var var160: Int;
        var var165: Int;
        var get9: Int;
        var get10: Int;
        var var169: Int;
        var var170: Int;
        var var171: Int;
        var var172: Int;
        var var178: Int;
        var get11: Int;
        var get12: Int;
        var var187: Int;
        var var188: Int;
        var var189: Int;
        var var190: Int;
        var get13: Int;
        var get14: Int;
        var var200: Int;
        var var202: Int;
        var get15: Int;
        var get16: Int;
        var var212: Int;
        var var213: Int;
        var var214: Int;
        var var215: Int;
        var var222: Int;
        var var226: Int;
        var var231: Int;
        var var41: Int;
        var var232: Int;
        var var234: Int;
        var var236: Int;
        var var237: Int;
        var get2: Int;
        var var241: Int;
        var var242: Int;
        var var243: Int;
        var var245: Int;
        var var248: Int;
        var var253: Int;
        var var48: Int;
        var var254: Int;
        var var256: Int;
        var var258: Int;
        var var259: Int;
        var get3: Int;
        var var263: Int;
        var var267: Int;
        var var271: Int;
        var var276: Int;
        var var277: Int;
        var var280: Int;
        var var283: Int;
        var var286: Int;
        var var287: Int;
        var get17: Int;
        var var292: Int;
        var var293: Int;
        var var294: Int;
        var var295: Int;
        var var308: Dynamic;
        var item4: Dynamic;
        var next4: Dynamic;
        var get18: Int;
        var get19: Int;
        var var324: Int;
        var var332: Int;
        var get20: Int;
        var var336: Int;
        var get21: Int;
        var var340: Int;
        var get22: Int;
        var var342: Int;
        var get23: Int;
        var get24: Int;
        var var352: Int;
        var get25: Int;
        var var356: Int;
        var get26: Int;
        var var358: Int;
        var var359: Int;
        var get27: Int;
        var var369: Int;
        var get28: Int;
        var var374: Int;
        var get29: Int;
        var var377: Int;
        var get30: Int;
        var var382: Int;
        var get31: Int;
        var var390: Int;
        var get32: Int;
        var var395: Int;
        var get33: Int;
        var var398: Int;
        var var399: Int;
        var get34: Int;
        var get35: Int;
        var get36: Int;
        var get37: Int;
        var get38: Int;
        var get39: Int;
        var get40: Int;
        var get41: Int;
        var get42: Int;
        var get43: Int;
        var get44: Int;
        var get45: Int;
        var get46: Int;
        var get47: Int;
        var var448: Int;
        var get48: Int;
        var get49: Int;
        var var468: Int;
        var get50: Int;
        var get51: Int;
        var var480: Int;
        var get52: Int;
        var get53: Int;
        var var490: Int;
        var get54: Int;
        var get55: Int;
        var var502: Int;
        var get56: Int;
        var get57: Int;
        var var517: Int;
        var get58: Int;
        var get59: Int;
        var var529: Int;
        var get60: Int;
        var get61: Int;
        var var539: Int;
        var var540: Int;
        var var550: Int;
        var var554: Int;
        var var559: Int;
        var var560: Int;
        var var563: Int;
        var var566: Int;
        var var569: Int;
        var get62: Int;
        var var576: Int;
        var var578: Int;
        var var582: Int;
        var var587: Int;
        var var588: Int;
        var var591: Int;
        var var593: Int;
        var var595: Int;
        var get63: Int;
        var var601: Int;
        var var603: Int;
        var var607: Int;
        var var612: Int;
        var var57: Int;
        var var613: Int;
        var var615: Int;
        var var617: Int;
        var get64: Int;
        var var622: Int;
        var var624: Int;
        var var627: Int;
        var var632: Int;
        var var63: Int;
        var var633: Int;
        var var635: Int;
        var var637: Int;
        var get65: Int;
        var var643: Int;
        var var649: Int;
        var var653: Int;
        var var658: Int;
        var var659: Int;
        var var662: Int;
        var var665: Int;
        var var668: Int;
        var get66: Int;
        var var675: Int;
        var var677: Int;
        var var681: Int;
        var var686: Int;
        var var687: Int;
        var var690: Int;
        var var693: Int;
        var var696: Int;
        var get67: Int;
        var var703: Int;
        var var705: Int;
        var var709: Int;
        var var714: Int;
        var var715: Int;
        var var718: Int;
        var var721: Int;
        var var724: Int;
        var get68: Int;
        var var729: Int;
        var var730: Int;
        var item5: Dynamic;
        var next5: Dynamic;
        var alpha2: haxe.io.Bytes;
        var var773: Int;
        var c: Int;
        var var784: Int;
        var get69: Int;
        var get70: Int;
        var var804: Int;
        var var809: Int;
        var var813: Int;
        var var818: Int;
        var var819: Int;
        var var822: Int;
        var var825: Int;
        var var828: Int;
        var var832: Int;
        var hHeight4: Int;
        var hWidth: Int;
        var var837: Int;
        var var838: Int;
        var get71: Int;
        var var844: Int;
        var get72: Int;
        var var850: Int;
        var get73: Int;
        var var854: Int;
        var var855: Int;
        var req: Int;
        var var862: Int;
        var hHeight5: Int;
        var bits: Int;
        var nbits: Int;
        var hWidth2: Int;
        var var867: Int;
        var get74: Int;
        var var875: Int;
        var get75: Int;
        var var881: Int;
        var get76: Int;
        var var887: Int;
        var get77: Int;
        var var891: Int;
        var var892: Int;
        var h: { var colbits: Int; var color: Pkg_format_png_Color; var height: Int; var interlaced: Bool; var width: Int; } = Tools.getHeader(d);
        if (bytes == null) {
            bgra = haxe.io.Bytes.alloc(h.width * h.height * 4);
        } else {
            bgra = bytes;
        }
        var data: haxe.io.Bytes = null;
        var fullData: haxe.io.BytesBuffer = null;
        var var10 = (@:privateAccess d.h);
        while (var10 != null) {
            var item2: Dynamic = var10.item;
            var c1: Pkg_format_png_Chunk = var10.item;
            var next2 = var10.next;
            var10 = var10.next;
            switch (c1) {
                case CData(b):
                    if (fullData != null) {
                        (@:privateAccess fullData.__add((@:privateAccess b.b), 0, b.length));
                    } else {
                        if (data == null) {
                            data = b;
                        } else {
                            bytesBuffer = new haxe.io.BytesBuffer();
                            fullData = bytesBuffer;
                            dataLength = data.length;
                            (@:privateAccess fullData.__add((@:privateAccess data.b), 0, data.length));
                            bLength = b.length;
                            (@:privateAccess fullData.__add((@:privateAccess b.b), 0, b.length));
                            data = null;
                        }
                    }
                default:
            }
        }
        if (fullData != null) {
            data = fullData.getBytes();
        }
        if (data == null) {
            throw "Data not found";
        }
        var run2: haxe.io.Bytes = Pkg_format_tools_Inflate.run(data);
        data = run2;
        var r: Int = 0;
        var w: Int = 0;
        var lineDelta: Int = 0;
        if (cast(flipY, Bool)) {
            lineDelta = -h.width * 8;
            w = (h.height - 1) * h.width * 4;
        }
        var flipY1: Int = (cast(flipY, Bool) ? -1 : 1);
        var hColor: Pkg_format_png_Color = h.color;
        switch (hColor) {
            case ColGrey(enumParam930):
                alpha1 = enumParam930;
                if (h.colbits != 8) {
                    throw "Unsupported color mode";
                }
                width = h.width;
                stride = (enumParam930 ? 2 : 1) * width + 1;
                if (run2.length < h.height * stride) {
                    throw "Not enough data";
                }
                var alphvaIdx: Int = -1;
                if (!enumParam930) {
                    var104 = (@:privateAccess d.h);
                    while (var104 != null) {
                        item3 = var104.item;
                        t = var104.item;
                        next3 = var104.next;
                        var104 = var104.next;
                        if (Type.enumIndex(t) == 4 && (Type.enumParameters(t)[0] : String) == "tRNS") {
                            data1 = (Type.enumParameters(t)[1] : haxe.io.Bytes);
                            if (data1.length >= 2) {
                                alphvaIdx = data1.get(1);
                            }
                            break;
                        }
                    }
                }
                var hHeight: Int = h.height;
                for (y in 0...hHeight) {
                    var30 = r;
                    r++;
                    f = data.get(var30);
                    switch (f) {
                        case 0:
                            if (alpha1) {
                                x1 = 0;
                                while (x1 < width) {
                                    x1++;
                                    var35 = r;
                                    r++;
                                    v = data.get(var35);
                                    var36 = w;
                                    w++;
                                    bgra.set(var36, v);
                                    var119 = w;
                                    w++;
                                    bgra.set(var119, v);
                                    var120 = w;
                                    w++;
                                    bgra.set(var120, v);
                                    var121 = w;
                                    w++;
                                    var37 = r;
                                    r++;
                                    bgra.set(var121, data.get(var37));
                                }
                            } else {
                                x1 = 0;
                                while (x1 < width) {
                                    x1++;
                                    var124 = r;
                                    r++;
                                    v = data.get(var124);
                                    var125 = w;
                                    w++;
                                    bgra.set(var125, v);
                                    var126 = w;
                                    w++;
                                    bgra.set(var126, v);
                                    var127 = w;
                                    w++;
                                    bgra.set(var127, v);
                                    var128 = w;
                                    w++;
                                    bgra.set(var128, (v == alphvaIdx ? 0 : 255));
                                }
                            }
                        case 1:
                            cv = 0;
                            ca = 0;
                            if (alpha1) {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    var38 = r;
                                    r++;
                                    get4 = data.get(var38);
                                    cv += get4;
                                    var133 = w;
                                    w++;
                                    bgra.set(var133, cv);
                                    var134 = w;
                                    w++;
                                    bgra.set(var134, cv);
                                    var135 = w;
                                    w++;
                                    bgra.set(var135, cv);
                                    var136 = r;
                                    r++;
                                    get5 = data.get(var136);
                                    ca += get5;
                                    var139 = w;
                                    w++;
                                    bgra.set(var139, ca);
                                }
                            } else {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    var141 = r;
                                    r++;
                                    get6 = data.get(var141);
                                    cv += get6;
                                    var144 = w;
                                    w++;
                                    bgra.set(var144, cv);
                                    var145 = w;
                                    w++;
                                    bgra.set(var145, cv);
                                    var146 = w;
                                    w++;
                                    bgra.set(var146, cv);
                                    var147 = w;
                                    w++;
                                    bgra.set(var147, (cv == alphvaIdx ? 0 : 255));
                                }
                            }
                        case 2:
                            stride1 = (y == 0 ? 0 : width * 4 * flipY1);
                            if (alpha1) {
                                x1 = 0;
                                while (x1 < width) {
                                    x1++;
                                    var152 = r;
                                    r++;
                                    get7 = data.get(var152);
                                    get8 = bgra.get(w - stride1);
                                    v = get7 + get8;
                                    var156 = w;
                                    w++;
                                    bgra.set(var156, v);
                                    var157 = w;
                                    w++;
                                    bgra.set(var157, v);
                                    var158 = w;
                                    w++;
                                    bgra.set(var158, v);
                                    var159 = w;
                                    w++;
                                    var160 = r;
                                    r++;
                                    bgra.set(var159, data.get(var160) + bgra.get(w - stride1));
                                }
                            } else {
                                x1 = 0;
                                while (x1 < width) {
                                    x1++;
                                    var165 = r;
                                    r++;
                                    get9 = data.get(var165);
                                    get10 = bgra.get(w - stride1);
                                    v = get9 + get10;
                                    var169 = w;
                                    w++;
                                    bgra.set(var169, v);
                                    var170 = w;
                                    w++;
                                    bgra.set(var170, v);
                                    var171 = w;
                                    w++;
                                    bgra.set(var171, v);
                                    var172 = w;
                                    w++;
                                    bgra.set(var172, (v == alphvaIdx ? 0 : 255));
                                }
                            }
                        case 3:
                            cv = 0;
                            ca = 0;
                            stride1 = (y == 0 ? 0 : width * 4 * flipY1);
                            if (alpha1) {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    var178 = r;
                                    r++;
                                    get11 = data.get(var178);
                                    get12 = bgra.get(w - stride1);
                                    cv = get11 + (cv + get12 >> 1) & 255;
                                    var187 = w;
                                    w++;
                                    bgra.set(var187, cv);
                                    var188 = w;
                                    w++;
                                    bgra.set(var188, cv);
                                    var189 = w;
                                    w++;
                                    bgra.set(var189, cv);
                                    var190 = r;
                                    r++;
                                    get13 = data.get(var190);
                                    get14 = bgra.get(w - stride1);
                                    ca = get13 + (ca + get14 >> 1) & 255;
                                    var200 = w;
                                    w++;
                                    bgra.set(var200, ca);
                                }
                            } else {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    var202 = r;
                                    r++;
                                    get15 = data.get(var202);
                                    get16 = bgra.get(w - stride1);
                                    cv = get15 + (cv + get16 >> 1) & 255;
                                    var212 = w;
                                    w++;
                                    bgra.set(var212, cv);
                                    var213 = w;
                                    w++;
                                    bgra.set(var213, cv);
                                    var214 = w;
                                    w++;
                                    bgra.set(var214, cv);
                                    var215 = w;
                                    w++;
                                    bgra.set(var215, (cv == alphvaIdx ? 0 : 255));
                                }
                            }
                        case 4:
                            stride1 = width * 4 * flipY1;
                            cv = 0;
                            ca = 0;
                            if (alpha1) {
                                for (x in 0...width) {
                                    if (y == 0) {
                                        var222 = 0;
                                    } else {
                                        var222 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var226 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var226 = 0;
                                    }
                                    var231 = cv + var222 - var226;
                                    var41 = cv + var222 - var226 - cv;
                                    if (cv + var222 - var226 - cv < 0) {
                                        var41 = -var41;
                                    }
                                    var232 = var231 - var222;
                                    if (var231 - var222 < 0) {
                                        var232 = -var232;
                                    }
                                    var234 = var231 - var226;
                                    if (var231 - var226 < 0) {
                                        var234 = -var234;
                                    }
                                    var236 = r;
                                    r++;
                                    if (var232 >= var41 && var234 >= var41) {
                                        var237 = cv;
                                    } else {
                                        if (var234 >= var232) {
                                            var237 = var222;
                                        } else {
                                            var237 = var226;
                                        }
                                    }
                                    get2 = data.get(var236);
                                    cv = var237 + get2 & 255;
                                    var241 = w;
                                    w++;
                                    bgra.set(var241, cv);
                                    var242 = w;
                                    w++;
                                    bgra.set(var242, cv);
                                    var243 = w;
                                    w++;
                                    bgra.set(var243, cv);
                                    if (y == 0) {
                                        var245 = 0;
                                    } else {
                                        var245 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var248 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var248 = 0;
                                    }
                                    var253 = ca + var245 - var248;
                                    var48 = ca + var245 - var248 - ca;
                                    if (ca + var245 - var248 - ca < 0) {
                                        var48 = -var48;
                                    }
                                    var254 = var253 - var245;
                                    if (var253 - var245 < 0) {
                                        var254 = -var254;
                                    }
                                    var256 = var253 - var248;
                                    if (var253 - var248 < 0) {
                                        var256 = -var256;
                                    }
                                    var258 = r;
                                    r++;
                                    if (var254 >= var48 && var256 >= var48) {
                                        var259 = ca;
                                    } else {
                                        if (var256 >= var254) {
                                            var259 = var245;
                                        } else {
                                            var259 = var248;
                                        }
                                    }
                                    get3 = data.get(var258);
                                    ca = var259 + get3 & 255;
                                    var263 = w;
                                    w++;
                                    bgra.set(var263, ca);
                                }
                            } else {
                                for (x in 0...width) {
                                    if (y == 0) {
                                        var267 = 0;
                                    } else {
                                        var267 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var271 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var271 = 0;
                                    }
                                    var276 = cv + var267 - var271;
                                    var277 = cv + var267 - var271 - cv;
                                    if (cv + var267 - var271 - cv < 0) {
                                        var277 = -var277;
                                    }
                                    var280 = var276 - var267;
                                    if (var276 - var267 < 0) {
                                        var280 = -var280;
                                    }
                                    var283 = var276 - var271;
                                    if (var276 - var271 < 0) {
                                        var283 = -var283;
                                    }
                                    var286 = r;
                                    r++;
                                    if (var280 >= var277 && var283 >= var277) {
                                        var287 = cv;
                                    } else {
                                        if (var283 >= var280) {
                                            var287 = var267;
                                        } else {
                                            var287 = var271;
                                        }
                                    }
                                    get17 = data.get(var286);
                                    cv = var287 + get17 & 255;
                                    var292 = w;
                                    w++;
                                    bgra.set(var292, cv);
                                    var293 = w;
                                    w++;
                                    bgra.set(var293, cv);
                                    var294 = w;
                                    w++;
                                    bgra.set(var294, cv);
                                    var295 = w;
                                    w++;
                                    bgra.set(var295, (cv == alphvaIdx ? 0 : 255));
                                }
                            }
                        default:
                            throw "Invalid filter " + f;
                    }
                    w += lineDelta;
                }
            case ColTrue(enumParam931):
                alpha1 = enumParam931;
                if (h.colbits != 8) {
                    throw "Unsupported color mode";
                }
                width = h.width;
                stride = (enumParam931 ? 4 : 3) * width + 1;
                if (run2.length < h.height * stride) {
                    throw "Not enough data";
                }
                var alphaRed: Int = -1;
                var alphaGreen: Int = -1;
                var alphaBlue: Int = -1;
                if (!enumParam931) {
                    var308 = (@:privateAccess d.h);
                    while (var308 != null) {
                        item4 = var308.item;
                        t = var308.item;
                        next4 = var308.next;
                        var308 = var308.next;
                        if (Type.enumIndex(t) == 4 && (Type.enumParameters(t)[0] : String) == "tRNS") {
                            data1 = (Type.enumParameters(t)[1] : haxe.io.Bytes);
                            if (data1.length >= 6) {
                                get18 = data1.get(1);
                                alphaRed = get18;
                                get19 = data1.get(3);
                                alphaGreen = get19;
                                alphaBlue = data1.get(5);
                            }
                            break;
                        }
                    }
                }
                var cr: Int = 0;
                var cg: Int = 0;
                var cb: Int = 0;
                ca = 0;
                var hHeight2: Int = h.height;
                for (y in 0...hHeight2) {
                    var324 = r;
                    r++;
                    f = data.get(var324);
                    switch (f) {
                        case 0:
                            if (alpha1) {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    var332 = w;
                                    w++;
                                    get20 = data.get(r + 2);
                                    bgra.set(var332, get20);
                                    var336 = w;
                                    w++;
                                    get21 = data.get(r + 1);
                                    bgra.set(var336, get21);
                                    var340 = w;
                                    w++;
                                    get22 = data.get(r);
                                    bgra.set(var340, get22);
                                    var342 = w;
                                    w++;
                                    get23 = data.get(r + 3);
                                    bgra.set(var342, get23);
                                    r += 4;
                                }
                            } else {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get24 = data.get(r + 2);
                                    cb = get24;
                                    var352 = w;
                                    w++;
                                    bgra.set(var352, cb);
                                    get25 = data.get(r + 1);
                                    cg = get25;
                                    var356 = w;
                                    w++;
                                    bgra.set(var356, cg);
                                    get26 = data.get(r);
                                    cr = get26;
                                    var358 = w;
                                    w++;
                                    bgra.set(var358, cr);
                                    var359 = w;
                                    w++;
                                    bgra.set(var359, (cr == alphaRed && cg == alphaGreen && cb == alphaBlue ? 0 : 255));
                                    r += 3;
                                }
                            }
                        case 1:
                            ca = 0;
                            cb = 0;
                            cg = cb;
                            cr = cb;
                            if (alpha1) {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get27 = data.get(r + 2);
                                    cb += get27;
                                    var369 = w;
                                    w++;
                                    bgra.set(var369, cb);
                                    get28 = data.get(r + 1);
                                    cg += get28;
                                    var374 = w;
                                    w++;
                                    bgra.set(var374, cg);
                                    get29 = data.get(r);
                                    cr += get29;
                                    var377 = w;
                                    w++;
                                    bgra.set(var377, cr);
                                    get30 = data.get(r + 3);
                                    ca += get30;
                                    var382 = w;
                                    w++;
                                    bgra.set(var382, ca);
                                    r += 4;
                                }
                            } else {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get31 = data.get(r + 2);
                                    cb += get31;
                                    var390 = w;
                                    w++;
                                    bgra.set(var390, cb);
                                    get32 = data.get(r + 1);
                                    cg += get32;
                                    var395 = w;
                                    w++;
                                    bgra.set(var395, cg);
                                    get33 = data.get(r);
                                    cr += get33;
                                    var398 = w;
                                    w++;
                                    bgra.set(var398, cr);
                                    var399 = w;
                                    w++;
                                    bgra.set(var399, (cr == alphaRed && cg == alphaGreen && cb == alphaBlue ? 0 : 255));
                                    r += 3;
                                }
                            }
                        case 2:
                            stride1 = (y == 0 ? 0 : width * 4 * flipY1);
                            if (alpha1) {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get34 = data.get(r + 2);
                                    get35 = bgra.get(w - stride1);
                                    bgra.set(w, get34 + get35);
                                    w++;
                                    get36 = data.get(r + 1);
                                    get37 = bgra.get(w - stride1);
                                    bgra.set(w, get36 + get37);
                                    w++;
                                    get38 = data.get(r);
                                    get39 = bgra.get(w - stride1);
                                    bgra.set(w, get38 + get39);
                                    w++;
                                    get40 = data.get(r + 3);
                                    get41 = bgra.get(w - stride1);
                                    bgra.set(w, get40 + get41);
                                    w++;
                                    r += 4;
                                }
                            } else {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get42 = data.get(r + 2);
                                    get43 = bgra.get(w - stride1);
                                    cb = get42 + get43;
                                    bgra.set(w, cb);
                                    w++;
                                    get44 = data.get(r + 1);
                                    get45 = bgra.get(w - stride1);
                                    cg = get44 + get45;
                                    bgra.set(w, cg);
                                    w++;
                                    get46 = data.get(r);
                                    get47 = bgra.get(w - stride1);
                                    cr = get46 + get47;
                                    bgra.set(w, cr);
                                    w++;
                                    var448 = w;
                                    w++;
                                    bgra.set(var448, (cr == alphaRed && cg == alphaGreen && cb == alphaBlue ? 0 : 255));
                                    r += 3;
                                }
                            }
                        case 3:
                            ca = 0;
                            cb = 0;
                            cg = cb;
                            cr = cb;
                            stride1 = (y == 0 ? 0 : width * 4 * flipY1);
                            if (alpha1) {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get48 = data.get(r + 2);
                                    get49 = bgra.get(w - stride1);
                                    cb = get48 + (cb + get49 >> 1) & 255;
                                    var468 = w;
                                    w++;
                                    bgra.set(var468, cb);
                                    get50 = data.get(r + 1);
                                    get51 = bgra.get(w - stride1);
                                    cg = get50 + (cg + get51 >> 1) & 255;
                                    var480 = w;
                                    w++;
                                    bgra.set(var480, cg);
                                    get52 = data.get(r);
                                    get53 = bgra.get(w - stride1);
                                    cr = get52 + (cr + get53 >> 1) & 255;
                                    var490 = w;
                                    w++;
                                    bgra.set(var490, cr);
                                    get54 = data.get(r + 3);
                                    get55 = bgra.get(w - stride1);
                                    ca = get54 + (ca + get55 >> 1) & 255;
                                    var502 = w;
                                    w++;
                                    bgra.set(var502, ca);
                                    r += 4;
                                }
                            } else {
                                x = 0;
                                while (x < width) {
                                    x++;
                                    get56 = data.get(r + 2);
                                    get57 = bgra.get(w - stride1);
                                    cb = get56 + (cb + get57 >> 1) & 255;
                                    var517 = w;
                                    w++;
                                    bgra.set(var517, cb);
                                    get58 = data.get(r + 1);
                                    get59 = bgra.get(w - stride1);
                                    cg = get58 + (cg + get59 >> 1) & 255;
                                    var529 = w;
                                    w++;
                                    bgra.set(var529, cg);
                                    get60 = data.get(r);
                                    get61 = bgra.get(w - stride1);
                                    cr = get60 + (cr + get61 >> 1) & 255;
                                    var539 = w;
                                    w++;
                                    bgra.set(var539, cr);
                                    var540 = w;
                                    w++;
                                    bgra.set(var540, (cr == alphaRed && cg == alphaGreen && cb == alphaBlue ? 0 : 255));
                                    r += 3;
                                }
                            }
                        case 4:
                            stride1 = width * 4 * flipY1;
                            ca = 0;
                            cb = 0;
                            cg = cb;
                            cr = cb;
                            if (alpha1) {
                                for (x in 0...width) {
                                    if (y == 0) {
                                        var550 = 0;
                                    } else {
                                        var550 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var554 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var554 = 0;
                                    }
                                    var559 = cb + var550 - var554;
                                    var560 = cb + var550 - var554 - cb;
                                    if (cb + var550 - var554 - cb < 0) {
                                        var560 = -var560;
                                    }
                                    var563 = var559 - var550;
                                    if (var559 - var550 < 0) {
                                        var563 = -var563;
                                    }
                                    var566 = var559 - var554;
                                    if (var559 - var554 < 0) {
                                        var566 = -var566;
                                    }
                                    if (var563 >= var560 && var566 >= var560) {
                                        var569 = cb;
                                    } else {
                                        if (var566 >= var563) {
                                            var569 = var550;
                                        } else {
                                            var569 = var554;
                                        }
                                    }
                                    get62 = data.get(r + 2);
                                    cb = var569 + get62 & 255;
                                    var576 = w;
                                    w++;
                                    bgra.set(var576, cb);
                                    if (y == 0) {
                                        var578 = 0;
                                    } else {
                                        var578 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var582 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var582 = 0;
                                    }
                                    var587 = cg + var578 - var582;
                                    var588 = cg + var578 - var582 - cg;
                                    if (cg + var578 - var582 - cg < 0) {
                                        var588 = -var588;
                                    }
                                    var591 = var587 - var578;
                                    if (var587 - var578 < 0) {
                                        var591 = -var591;
                                    }
                                    var593 = var587 - var582;
                                    if (var587 - var582 < 0) {
                                        var593 = -var593;
                                    }
                                    if (var591 >= var588 && var593 >= var588) {
                                        var595 = cg;
                                    } else {
                                        if (var593 >= var591) {
                                            var595 = var578;
                                        } else {
                                            var595 = var582;
                                        }
                                    }
                                    get63 = data.get(r + 1);
                                    cg = var595 + get63 & 255;
                                    var601 = w;
                                    w++;
                                    bgra.set(var601, cg);
                                    if (y == 0) {
                                        var603 = 0;
                                    } else {
                                        var603 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var607 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var607 = 0;
                                    }
                                    var612 = cr + var603 - var607;
                                    var57 = cr + var603 - var607 - cr;
                                    if (cr + var603 - var607 - cr < 0) {
                                        var57 = -var57;
                                    }
                                    var613 = var612 - var603;
                                    if (var612 - var603 < 0) {
                                        var613 = -var613;
                                    }
                                    var615 = var612 - var607;
                                    if (var612 - var607 < 0) {
                                        var615 = -var615;
                                    }
                                    if (var613 >= var57 && var615 >= var57) {
                                        var617 = cr;
                                    } else {
                                        if (var615 >= var613) {
                                            var617 = var603;
                                        } else {
                                            var617 = var607;
                                        }
                                    }
                                    get64 = data.get(r);
                                    cr = var617 + get64 & 255;
                                    var622 = w;
                                    w++;
                                    bgra.set(var622, cr);
                                    if (y == 0) {
                                        var624 = 0;
                                    } else {
                                        var624 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var627 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var627 = 0;
                                    }
                                    var632 = ca + var624 - var627;
                                    var63 = ca + var624 - var627 - ca;
                                    if (ca + var624 - var627 - ca < 0) {
                                        var63 = -var63;
                                    }
                                    var633 = var632 - var624;
                                    if (var632 - var624 < 0) {
                                        var633 = -var633;
                                    }
                                    var635 = var632 - var627;
                                    if (var632 - var627 < 0) {
                                        var635 = -var635;
                                    }
                                    if (var633 >= var63 && var635 >= var63) {
                                        var637 = ca;
                                    } else {
                                        if (var635 >= var633) {
                                            var637 = var624;
                                        } else {
                                            var637 = var627;
                                        }
                                    }
                                    get65 = data.get(r + 3);
                                    ca = var637 + get65 & 255;
                                    var643 = w;
                                    w++;
                                    bgra.set(var643, ca);
                                    r += 4;
                                }
                            } else {
                                for (x in 0...width) {
                                    if (y == 0) {
                                        var649 = 0;
                                    } else {
                                        var649 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var653 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var653 = 0;
                                    }
                                    var658 = cb + var649 - var653;
                                    var659 = cb + var649 - var653 - cb;
                                    if (cb + var649 - var653 - cb < 0) {
                                        var659 = -var659;
                                    }
                                    var662 = var658 - var649;
                                    if (var658 - var649 < 0) {
                                        var662 = -var662;
                                    }
                                    var665 = var658 - var653;
                                    if (var658 - var653 < 0) {
                                        var665 = -var665;
                                    }
                                    if (var662 >= var659 && var665 >= var659) {
                                        var668 = cb;
                                    } else {
                                        if (var665 >= var662) {
                                            var668 = var649;
                                        } else {
                                            var668 = var653;
                                        }
                                    }
                                    get66 = data.get(r + 2);
                                    cb = var668 + get66 & 255;
                                    var675 = w;
                                    w++;
                                    bgra.set(var675, cb);
                                    if (y == 0) {
                                        var677 = 0;
                                    } else {
                                        var677 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var681 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var681 = 0;
                                    }
                                    var686 = cg + var677 - var681;
                                    var687 = cg + var677 - var681 - cg;
                                    if (cg + var677 - var681 - cg < 0) {
                                        var687 = -var687;
                                    }
                                    var690 = var686 - var677;
                                    if (var686 - var677 < 0) {
                                        var690 = -var690;
                                    }
                                    var693 = var686 - var681;
                                    if (var686 - var681 < 0) {
                                        var693 = -var693;
                                    }
                                    if (var690 >= var687 && var693 >= var687) {
                                        var696 = cg;
                                    } else {
                                        if (var693 >= var690) {
                                            var696 = var677;
                                        } else {
                                            var696 = var681;
                                        }
                                    }
                                    get67 = data.get(r + 1);
                                    cg = var696 + get67 & 255;
                                    var703 = w;
                                    w++;
                                    bgra.set(var703, cg);
                                    if (y == 0) {
                                        var705 = 0;
                                    } else {
                                        var705 = bgra.get(w - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var709 = bgra.get(w - stride1 - 4);
                                    } else {
                                        var709 = 0;
                                    }
                                    var714 = cr + var705 - var709;
                                    var715 = cr + var705 - var709 - cr;
                                    if (cr + var705 - var709 - cr < 0) {
                                        var715 = -var715;
                                    }
                                    var718 = var714 - var705;
                                    if (var714 - var705 < 0) {
                                        var718 = -var718;
                                    }
                                    var721 = var714 - var709;
                                    if (var714 - var709 < 0) {
                                        var721 = -var721;
                                    }
                                    if (var718 >= var715 && var721 >= var715) {
                                        var724 = cr;
                                    } else {
                                        if (var721 >= var718) {
                                            var724 = var705;
                                        } else {
                                            var724 = var709;
                                        }
                                    }
                                    get68 = data.get(r);
                                    cr = var724 + get68 & 255;
                                    var729 = w;
                                    w++;
                                    bgra.set(var729, cr);
                                    var730 = w;
                                    w++;
                                    bgra.set(var730, (cr == alphaRed && cg == alphaGreen && cb == alphaBlue ? 0 : 255));
                                    r += 3;
                                }
                            }
                        default:
                            throw "Invalid filter " + f;
                    }
                    w += lineDelta;
                }
            case ColIndexed:
                var pal: haxe.io.Bytes = Tools.getPalette(d);
                if (pal == null) {
                    throw "PNG Palette is missing";
                }
                var alpha: haxe.io.Bytes = null;
                var var736 = (@:privateAccess d.h);
                while (var736 != null) {
                    item5 = var736.item;
                    t = var736.item;
                    next5 = var736.next;
                    var736 = var736.next;
                    if (Type.enumIndex(t) == 4 && (Type.enumParameters(t)[0] : String) == "tRNS") {
                        data1 = (Type.enumParameters(t)[1] : haxe.io.Bytes);
                        alpha = data1;
                        break;
                    }
                }
                if (alpha != null && alpha.length < 1 << h.colbits) {
                    alpha2 = haxe.io.Bytes.alloc(1 << h.colbits);
                    alpha2.blit(0, alpha, 0, alpha.length);
                    alpha2.fill(alpha.length, alpha2.length - alpha.length, 255);
                    alpha = alpha2;
                }
                width = h.width;
                stride = Math.ceil(width * h.colbits / 8.0) + 1;
                if (data.length < h.height * stride) {
                    throw "Not enough data";
                }
                var rline: Int = h.width * h.colbits >> 3;
                var hHeight3: Int = h.height;
                for (y in 0...hHeight3) {
                    var773 = r;
                    r++;
                    f = data.get(var773);
                    if (f == 0) {
                        r += rline;
                    } else {
                        switch (f) {
                            case 1:
                                c = 0;
                                x = 0;
                                while (x < width) {
                                    x++;
                                    v = data.get(r);
                                    c += v;
                                    var784 = r;
                                    r++;
                                    data.set(var784, c & 255);
                                }
                            case 2:
                                stride1 = (y == 0 ? 0 : rline + 1);
                                x = 0;
                                while (x < width) {
                                    x++;
                                    v = data.get(r);
                                    get69 = data.get(r - stride1);
                                    data.set(r, v + get69);
                                    r++;
                                }
                            case 3:
                                c = 0;
                                stride1 = (y == 0 ? 0 : rline + 1);
                                x = 0;
                                while (x < width) {
                                    x++;
                                    v = data.get(r);
                                    get70 = data.get(r - stride1);
                                    c = v + (c + get70 >> 1) & 255;
                                    var804 = r;
                                    r++;
                                    data.set(var804, c);
                                }
                            case 4:
                                stride1 = rline + 1;
                                c = 0;
                                for (x in 0...width) {
                                    v = data.get(r);
                                    if (y == 0) {
                                        var809 = 0;
                                    } else {
                                        var809 = data.get(r - stride1);
                                    }
                                    if (x != 0 && y != 0) {
                                        var813 = data.get(r - stride1 - 1);
                                    } else {
                                        var813 = 0;
                                    }
                                    var818 = c + var809 - var813;
                                    var819 = c + var809 - var813 - c;
                                    if (c + var809 - var813 - c < 0) {
                                        var819 = -var819;
                                    }
                                    var822 = var818 - var809;
                                    if (var818 - var809 < 0) {
                                        var822 = -var822;
                                    }
                                    var825 = var818 - var813;
                                    if (var818 - var813 < 0) {
                                        var825 = -var825;
                                    }
                                    if (var822 >= var819 && var825 >= var819) {
                                        var828 = c;
                                    } else {
                                        if (var825 >= var822) {
                                            var828 = var809;
                                        } else {
                                            var828 = var813;
                                        }
                                    }
                                    c = var828 + v & 255;
                                    var832 = r;
                                    r++;
                                    data.set(var832, c);
                                }
                            default:
                                throw "Invalid filter " + f;
                        }
                    }
                }
                r = 0;
                if (h.colbits == 8) {
                    y = 0;
                    hHeight4 = h.height;
                    while (y < hHeight4) {
                        y++;
                        r++;
                        x = 0;
                        hWidth = h.width;
                        while (x < hWidth) {
                            x++;
                            var837 = r;
                            r++;
                            c = data.get(var837);
                            var838 = w;
                            w++;
                            get71 = pal.get(c * 3 + 2);
                            bgra.set(var838, get71);
                            var844 = w;
                            w++;
                            get72 = pal.get(c * 3 + 1);
                            bgra.set(var844, get72);
                            var850 = w;
                            w++;
                            get73 = pal.get(c * 3);
                            bgra.set(var850, get73);
                            var854 = w;
                            w++;
                            if (alpha != null) {
                                var855 = alpha.get(c);
                            } else {
                                var855 = 255;
                            }
                            bgra.set(var854, var855);
                        }
                        w += lineDelta;
                    }
                } else {
                    if (h.colbits < 8) {
                        req = h.colbits;
                        var862 = (1 << req) - 1;
                        y = 0;
                        hHeight5 = h.height;
                        while (y < hHeight5) {
                            y++;
                            r++;
                            bits = 0;
                            nbits = 0;
                            x = 0;
                            hWidth2 = h.width;
                            while (x < hWidth2) {
                                x++;
                                if (nbits < req) {
                                    var867 = r;
                                    r++;
                                    get74 = data.get(var867);
                                    bits = bits << 8 | get74;
                                    nbits += 8;
                                }
                                c = bits >>> nbits - req & var862;
                                nbits -= req;
                                var875 = w;
                                w++;
                                get75 = pal.get(c * 3 + 2);
                                bgra.set(var875, get75);
                                var881 = w;
                                w++;
                                get76 = pal.get(c * 3 + 1);
                                bgra.set(var881, get76);
                                var887 = w;
                                w++;
                                get77 = pal.get(c * 3);
                                bgra.set(var887, get77);
                                var891 = w;
                                w++;
                                if (alpha != null) {
                                    var892 = alpha.get(c);
                                } else {
                                    var892 = 255;
                                }
                                bgra.set(var891, var892);
                            }
                            w += lineDelta;
                        }
                    } else {
                        throw h.colbits + " indexed bits per pixel not supported";
                    }
                }
        }
        return bgra;
    }

    public static function getPalette(d: haxe.ds.List<Pkg_format_png_Chunk>): haxe.io.Bytes {
        var var1 = (@:privateAccess d.h);
        while (var1 != null) {
            var item2: Dynamic = var1.item;
            var c: Pkg_format_png_Chunk = var1.item;
            var next2 = var1.next;
            var1 = var1.next;
            switch (c) {
                case CPalette(b):
                    return b;
                default:
            }
        }
        return null;
    }

    public static function getHeader(d: haxe.ds.List<Pkg_format_png_Chunk>): { var colbits: Int; var color: Pkg_format_png_Color; var height: Int; var interlaced: Bool; var width: Int; } {
        var var1 = (@:privateAccess d.h);
        while (var1 != null) {
            var item2: Dynamic = var1.item;
            var c: Pkg_format_png_Chunk = var1.item;
            var next2 = var1.next;
            var1 = var1.next;
            switch (c) {
                case CHeader(h):
                    return h;
                default:
            }
        }
        throw "Header not found";
    }
}
