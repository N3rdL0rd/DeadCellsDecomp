package hxd;

import format.png.Chunk as Pkg_format_png_Chunk;
import format.png.Tools as Pkg_format_png_Tools;
import format.png.Writer as Pkg_format_png_Writer;

class Pixels {
    public var bytes: haxe.io.Bytes;
    public var width: Int;
    public var height: Int;
    public var offset: Int;
    public var flags: Int;
    public var bytesPerPixel: Int;
    public var innerFormat: hxd.PixelFormat;

    public function new(width: Int, height: Int, bytes: haxe.io.Bytes, format_: hxd.PixelFormat, offset: Int = 0) {
        this.width = width;
        this.height = height;
        this.bytes = bytes;
        this.set_innerFormat(format_);
        this.offset = offset;
        this.flags = 0;
    }

    public static function alloc(width: Int, height: Int, format_: hxd.PixelFormat): hxd.Pixels {
        return new hxd.Pixels(width, height, haxe.io.Bytes.alloc(width * height * hxd.Pixels.getBytesPerPixel(format_)), format_);
    }

    public static function getBytesPerPixel(format_: hxd.PixelFormat): Int {
        switch (format_) {
            case ARGB, BGRA, RGBA, SRGB, SRGB_ALPHA:
            case RGBA16F:
                return 8;
            case RGBA32F:
                return 16;
            case R8:
                return 1;
            case R16F:
                return 2;
            case R32F:
                return 4;
            case RG8:
                return 2;
            case RG16F:
                return 4;
            case RG32F:
                return 8;
            case RGB8:
                return 3;
            case RGB16F:
                return 6;
            case RGB32F:
                return 12;
            case RGB10A2:
                return 4;
            case RG11B10UF:
                return 4;
            default:
                return 0;
        }
        return 4;
    }

    public function set_innerFormat(fmt: hxd.PixelFormat): hxd.PixelFormat {
        this.innerFormat = fmt;
        this.bytesPerPixel = hxd.Pixels.getBytesPerPixel(fmt);
        return fmt;
    }

    public function invalidFormat(): Void {
        throw "Unsupported format for this operation : " + Std.string(this.innerFormat);
    }

    public function sub(x: Int, y: Int, width: Int, height: Int): hxd.Pixels {
        var var13: Int;
        var var34: Int;
        var p: Int;
        if (x < 0 || y < 0 || this.width < x + width || this.height < y + height) {
            throw "Pixels.sub() outside bounds";
        }
        var out: haxe.io.Bytes = haxe.io.Bytes.alloc(width * height * this.bytesPerPixel);
        var stride: Int = width * this.bytesPerPixel;
        var outP: Int = 0;
        for (dy in 0...height) {
            var13 = y + dy;
            if (this.flags & 4 != 0) {
                var34 = this.height - 1 - var13;
            } else {
                var34 = var13;
            }
            p = (x + var34 * this.width) * this.bytesPerPixel + this.offset;
            out.blit(outP, this.bytes, p, stride);
            outP += stride;
        }
        return new hxd.Pixels(width, height, out, this.innerFormat);
    }

    public function blit(x: Int, y: Int, src: hxd.Pixels, srcX: Int, srcY: Int, width: Int, height: Int): Void {
        var var16: Int;
        var var44: Int;
        var srcP: Int;
        var var49: Int;
        var var55: Int;
        var dstP: Int;
        if (x < 0 || y < 0 || this.width < x + width || this.height < y + height) {
            throw "Pixels.blit() outside bounds";
        }
        if (srcX < 0 || srcX < 0 || src.width < srcX + width || src.height < srcY + height) {
            throw "Pixels.blit() outside src bounds";
        }
        if (this.flags & 1 != 0) {
            this.copyInner();
        }
        src.convert(this.innerFormat);
        var bpp: Int = this.bytesPerPixel;
        var stride: Int = width * bpp;
        for (dy in 0...height) {
            var16 = dy + srcY;
            if (src.flags & 4 != 0) {
                var44 = src.height - 1 - var16;
            } else {
                var44 = var16;
            }
            srcP = (srcX + var44 * src.width) * bpp + src.offset;
            var49 = dy + y;
            if (this.flags & 4 != 0) {
                var55 = this.height - 1 - var49;
            } else {
                var55 = var49;
            }
            dstP = (x + var55 * this.width) * bpp + this.offset;
            this.bytes.blit(dstP, src.bytes, srcP, stride);
        }
    }

    public function toVector(): Array<Int> {
        var y: Int;
        var x: Int;
        var width2: Int;
        var v: Int;
        var var18: Int;
        var width3: Int;
        var var16: Int;
        var int32: Int;
        var width4: Int;
        var var81: Int;
        var var22: Int = this.width * this.height;
        var var4: Array<Int> = ([] : Array<Int>);
        if (var22 > 0) {
            var4[var22 - 1] = cast(null, Int);
        }
        var vec: Array<Int> = var4;
        var idx: Int = 0;
        var p: Int = this.offset;
        var dl: Int = 0;
        if (this.flags & 4 != 0) {
            p += (this.height - 1) * this.width * this.bytesPerPixel;
            dl = -this.width * 2 * this.bytesPerPixel;
        }
        var var47: Int = Type.enumIndex(this.innerFormat);
        switch (var47) {
            case 0:
                y = 0;
                var height2: Int = this.height;
                while (y < height2) {
                    y++;
                    x = 0;
                    width2 = this.width;
                    while (x < width2) {
                        x++;
                        v = this.bytes.getInt32(p);
                        var18 = idx;
                        idx++;
                        vec[var18] = v >>> 24 | (v >> 8 & 65280) | (v << 8 & 16711680) | v << 24;
                        p += 4;
                    }
                    p += dl;
                }
            case 1:
                y = 0;
                var height3: Int = this.height;
                while (y < height3) {
                    y++;
                    x = 0;
                    width3 = this.width;
                    while (x < width3) {
                        x++;
                        var16 = idx;
                        idx++;
                        int32 = this.bytes.getInt32(p);
                        vec[var16] = int32;
                        p += 4;
                    }
                    p += dl;
                }
            case 2:
                y = 0;
                var height4: Int = this.height;
                while (y < height4) {
                    y++;
                    x = 0;
                    width4 = this.width;
                    while (x < width4) {
                        x++;
                        v = this.bytes.getInt32(p);
                        var81 = idx;
                        idx++;
                        vec[var81] = v & -16711936 | (v << 16 & 16711680) | (v >> 16 & 255);
                        p += 4;
                    }
                    p += dl;
                }
            default:
                this.invalidFormat();
        }
        return vec;
    }

    public function makeSquare(copy: Null<Bool>): hxd.Pixels {
        var w: Int = this.width;
        var h: Int = this.height;
        var tw: Int = (w == 0 ? 0 : 1);
        var th: Int = (h == 0 ? 0 : 1);
        while (tw < w) {
            tw = tw << 1;
        }
        while (th < h) {
            th = th << 1;
        }
        if (w == tw && h == th) {
            return this;
        }
        var bpp: Int = this.bytesPerPixel;
        var out: haxe.io.Bytes = haxe.io.Bytes.alloc(tw * th * bpp);
        var p: Int = 0;
        var b: Int = this.offset;
        var y: Int = 0;
        while (y < h) {
            y++;
            out.blit(p, this.bytes, b, w * bpp);
            p += w * bpp;
            b += w * bpp;
            var i: Int = 0;
            var var34: Int = (tw - w) * bpp >> 2;
            while (i < var34) {
                i++;
                out.setInt32(p, 0);
                p += 4;
            }
        }
        var i1: Int = 0;
        var var39: Int = (th - h) * tw * bpp >> 2;
        while (i1 < var39) {
            i1++;
            out.setInt32(p, 0);
            p += 4;
        }
        if (cast(copy, Bool)) {
            return new hxd.Pixels(tw, th, out, this.innerFormat);
        }
        this.bytes = out;
        this.width = tw;
        this.height = th;
        return this;
    }

    public function copyInner(): Void {
        var old: haxe.io.Bytes = this.bytes;
        this.bytes = haxe.io.Bytes.alloc(this.width * this.height * this.bytesPerPixel);
        this.bytes.blit(0, old, this.offset, this.width * this.height * this.bytesPerPixel);
        this.offset = 0;
        this.flags = this.flags & -2;
    }

    public function setFlip(b: Bool): Void {
        var p1: Int;
        var p2: Int;
        var x: Int;
        var var11: Int;
        var a: Int;
        var b1: Int;
        if ((this.flags & 4 != 0) == b) {
            return;
        }
        if (this.flags & 1 != 0) {
            this.copyInner();
        }
        if (b) {
            this.flags = this.flags | 4;
        } else {
            this.flags = this.flags & -5;
        }
        var stride: Int = this.width * this.bytesPerPixel;
        if (stride % 4 != 0) {
            this.invalidFormat();
        }
        var var36: Int = this.height >> 1;
        for (y in 0...var36) {
            p1 = y * stride + this.offset;
            p2 = (this.height - 1 - y) * stride + this.offset;
            x = 0;
            var11 = stride >> 2;
            while (x < var11) {
                x++;
                a = this.bytes.getInt32(p1);
                b1 = this.bytes.getInt32(p2);
                this.bytes.setInt32(p1, b1);
                this.bytes.setInt32(p2, a);
                p1 += 4;
                p2 += 4;
            }
        }
    }

    public function convert(target: hxd.PixelFormat): Void {
        var var41: Int;
        var p: Int;
        var a: Int;
        var r: Int;
        var g: Int;
        var b: Int;
        var var45: Int;
        var var46: Int;
        var var47: Int;
        var var51: Int;
        var var57: Int;
        var var82: Int;
        var var92: Int;
        var var93: Int;
        var var94: Int;
        var var98: Int;
        var nbytes: haxe.io.Bytes;
        var out: hl.Bytes;
        var var114: Int;
        var p1: Int;
        var p2: Int;
        var var119: Int;
        var var137: Int;
        var var153: Int;
        var var159: Int;
        if (this.innerFormat == target) {
            return;
        }
        if (this.flags & 1 != 0) {
            this.copyInner();
        }
        var bytes: hl.Bytes = (@:privateAccess this.bytes.b);
        var var23: Int = Type.enumIndex(this.innerFormat);
        switch (var23) {
            case 0:
                switch (target) {
                    case BGRA:
                        var41 = this.width * this.height;
                        for (i in 0...var41) {
                            p = (i << 2) + this.offset;
                            a = bytes[p];
                            r = bytes[p + 1];
                            g = bytes[p + 2];
                            b = bytes[p + 3];
                            var45 = p;
                            p++;
                            bytes[var45] = b;
                            var46 = p;
                            p++;
                            bytes[var46] = g;
                            var47 = p;
                            p++;
                            bytes[var47] = r;
                            bytes[p] = a;
                        }
                    case RGBA:
                        var51 = this.width * this.height;
                        for (i in 0...var51) {
                            p = (i << 2) + this.offset;
                            a = bytes[p];
                            var57 = bytes[p + 1];
                            bytes[p] = bytes[p + 1];
                            bytes[p + 1] = bytes[p + 2];
                            bytes[p + 2] = bytes[p + 3];
                            bytes[p + 3] = a;
                        }
                    default:
                        throw 'Cannot convert from ${Std.string(this.innerFormat)} to ${Std.string(target)}';
                }
            case 1:
                switch (target) {
                    case ARGB:
                        var82 = this.width * this.height;
                        for (i in 0...var82) {
                            p = (i << 2) + this.offset;
                            a = bytes[p];
                            r = bytes[p + 1];
                            g = bytes[p + 2];
                            b = bytes[p + 3];
                            var92 = p;
                            p++;
                            bytes[var92] = b;
                            var93 = p;
                            p++;
                            bytes[var93] = g;
                            var94 = p;
                            p++;
                            bytes[var94] = r;
                            bytes[p] = a;
                        }
                    case RGBA:
                        var98 = this.width * this.height;
                        for (i in 0...var98) {
                            p = (i << 2) + this.offset;
                            b = bytes[p];
                            r = bytes[p + 2];
                            bytes[p] = r;
                            bytes[p + 2] = b;
                        }
                    case RG8:
                        nbytes = haxe.io.Bytes.alloc(this.width * this.height * 2);
                        out = (@:privateAccess nbytes.b);
                        var114 = this.width * this.height;
                        for (i in 0...var114) {
                            p1 = i << 1;
                            p2 = i << 2;
                            var119 = bytes[p2 + 2];
                            out[p1] = bytes[p2 + 2];
                            out[p1 + 1] = bytes[p2 + 1];
                        }
                        this.bytes = nbytes;
                    default:
                        throw 'Cannot convert from ${Std.string(this.innerFormat)} to ${Std.string(target)}';
                }
            case 2:
                switch (target) {
                    case ARGB:
                        var137 = this.width * this.height;
                        for (i in 0...var137) {
                            p = (i << 2) + this.offset;
                            a = bytes[p + 3];
                            bytes[p + 3] = bytes[p + 2];
                            bytes[p + 2] = bytes[p + 1];
                            var153 = bytes[p];
                            bytes[p + 1] = bytes[p];
                            bytes[p] = a;
                        }
                    case BGRA:
                        var159 = this.width * this.height;
                        for (i in 0...var159) {
                            p = (i << 2) + this.offset;
                            b = bytes[p];
                            r = bytes[p + 2];
                            bytes[p] = r;
                            bytes[p + 2] = b;
                        }
                    default:
                        throw 'Cannot convert from ${Std.string(this.innerFormat)} to ${Std.string(target)}';
                }
            default:
                throw 'Cannot convert from ${Std.string(this.innerFormat)} to ${Std.string(target)}';
        }
        this.set_innerFormat(target);
    }

    public function getPixel(x: Int, y: Int): Int {
        var var16: Int;
        if (this.flags & 4 != 0) {
            var16 = this.height - 1 - y;
        } else {
            var16 = y;
        }
        var p: Int = (x + var16 * this.width) * this.bytesPerPixel + this.offset;
        var var22: Int = Type.enumIndex(this.innerFormat);
        switch (var22) {
            case 0:
                var int32: Int = this.bytes.getInt32(p);
                return int32 >>> 24 | (int32 >> 8 & 65280) | (int32 << 8 & 16711680) | int32 << 24;
            case 1:
                return this.bytes.getInt32(p);
            case 2:
                var int322: Int = this.bytes.getInt32(p);
                return int322 & -16711936 | (int322 << 16 & 16711680) | (int322 >> 16 & 255);
            default:
                this.invalidFormat();
                return 0;
        }
    }

    public function setPixel(x: Int, y: Int, color: Int): Void {
        var var17: Int;
        if (this.flags & 4 != 0) {
            var17 = this.height - 1 - y;
        } else {
            var17 = y;
        }
        var p: Int = (x + var17 * this.width) * this.bytesPerPixel + this.offset;
        if (this.flags & 1 != 0) {
            this.copyInner();
        }
        var var27: Int = Type.enumIndex(this.innerFormat);
        switch (var27) {
            case 0:
                this.bytes.setInt32(p, color >>> 24 | (color >> 8 & 65280) | (color << 8 & 16711680) | color << 24);
            case 1:
                this.bytes.setInt32(p, color);
            case 2:
                this.bytes.setInt32(p, color & -16711936 | (color << 16 & 16711680) | (color >> 16 & 255));
            default:
                this.invalidFormat();
        }
    }

    public function dispose(): Void {
        this.bytes = null;
    }

    public function toPNG(level_: Null<Int> = 9): haxe.io.Bytes {
        var png: haxe.ds.List<Pkg_format_png_Chunk>;
        this.setFlip(false);
        if (Type.enumIndex(this.innerFormat) == 0) {
            png = Pkg_format_png_Tools.build32ARGB(this.width, this.height, this.bytes, level_);
        } else {
            this.convert(hxd.PixelFormat.BGRA);
            png = Pkg_format_png_Tools.build32BGRA(this.width, this.height, this.bytes, level_);
        }
        var o: haxe.io.BytesOutput = new haxe.io.BytesOutput();
        (new Pkg_format_png_Writer(o)).write(png);
        return o.getBytes();
    }
}

abstract PixelsARGB(Dynamic) from Dynamic to Dynamic {
    public static function fromPixels(p: hxd.Pixels): hxd.Pixels {
        p.convert(hxd.PixelFormat.ARGB);
        p.setFlip(false);
        return p;
    }
}
