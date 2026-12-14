package format.png;

import format.png.Chunk as Pkg_format_png_Chunk;
import format.png.Color as Pkg_format_png_Color;

class Writer {
    public var o: haxe.io.Output;

    public function new(o: haxe.io.Output) {
        this.o = o;
        o.bigEndian = true;
    }

    public function write(png: haxe.ds.List<Pkg_format_png_Chunk>): Void {
        var alpha: Bool;
        var b2: Int = 137;
        this.o.writeByte(b2);
        b2 = 80;
        this.o.writeByte(b2);
        b2 = 78;
        this.o.writeByte(b2);
        b2 = 71;
        this.o.writeByte(b2);
        b2 = 13;
        this.o.writeByte(b2);
        b2 = 10;
        this.o.writeByte(b2);
        b2 = 26;
        this.o.writeByte(b2);
        b2 = 10;
        this.o.writeByte(b2);
        var var6 = (@:privateAccess png.h);
        while (var6 != null) {
            var item2: Dynamic = var6.item;
            var c: Pkg_format_png_Chunk = var6.item;
            var next2 = var6.next;
            var6 = var6.next;
            switch (c) {
                case CEnd:
                    this.writeChunk("IEND", haxe.io.Bytes.alloc(0));
                case CHeader(h):
                    var b1: haxe.io.BytesOutput = new haxe.io.BytesOutput();
                    b1.bigEndian = true;
                    b1.writeInt32(h.width);
                    b1.writeInt32(h.height);
                    b1.writeByte(h.colbits);
                    var hColor: Pkg_format_png_Color = h.color;
                    var var28: Int = Type.enumIndex(hColor);
                    switch (hColor) {
                        case ColGrey(alpha):
                            var28 = (alpha ? 4 : 0);
                        case ColTrue(alpha):
                            var28 = (alpha ? 6 : 2);
                        case ColIndexed:
                            var28 = 3;
                    }
                    b1.writeByte(var28);
                    b1.writeByte(0);
                    b1.writeByte(0);
                    b1.writeByte((h.interlaced ? 1 : 0));
                    this.writeChunk("IHDR", b1.getBytes());
                case CData(d):
                    this.writeChunk("IDAT", d);
                case CPalette(enumParam45):
                    var b: haxe.io.Bytes = enumParam45;
                    this.writeChunk("PLTE", enumParam45);
                case CUnknown(id, data):
                    this.writeChunk(id, data);
            }
        }
    }

    public function writeChunk(id: String, data: haxe.io.Bytes): Void {
        var var361: Int;
        var var355: Int = 0;
        var var362: Int;
        var var370: Int;
        var var371: Int;
        var var379: Int;
        var var380: Int;
        var var388: Int;
        var var389: Int;
        var var397: Int;
        var var398: Int;
        var var406: Int;
        var var407: Int;
        var var415: Int;
        this.o.writeInt32(data.length);
        this.o.writeString(id, null);
        this.o.write(data);
        var var24: Int = -1 ^ cast(id.charCodeAt(0), Int) & 255;
        var var30: Int = var24 >>> 1 ^ (-(var24 & 1) & -306674912);
        var var39: Int = var30 >>> 1 ^ (-(var30 & 1) & -306674912);
        var var48: Int = var39 >>> 1 ^ (-(var39 & 1) & -306674912);
        var var57: Int = var48 >>> 1 ^ (-(var48 & 1) & -306674912);
        var var66: Int = var57 >>> 1 ^ (-(var57 & 1) & -306674912);
        var var75: Int = var66 >>> 1 ^ (-(var66 & 1) & -306674912);
        var var84: Int = var75 >>> 1 ^ (-(var75 & 1) & -306674912);
        var var97: Int = -1 >>> 8 ^ var84 >>> 1 ^ (-(var84 & 1) & -306674912);
        var var98: Int = var97;
        var var105: Int = var97 ^ cast(id.charCodeAt(1), Int) & 255;
        var var113: Int = var105 >>> 1 ^ (-(var105 & 1) & -306674912);
        var var122: Int = var113 >>> 1 ^ (-(var113 & 1) & -306674912);
        var var131: Int = var122 >>> 1 ^ (-(var122 & 1) & -306674912);
        var var140: Int = var131 >>> 1 ^ (-(var131 & 1) & -306674912);
        var var149: Int = var140 >>> 1 ^ (-(var140 & 1) & -306674912);
        var var158: Int = var149 >>> 1 ^ (-(var149 & 1) & -306674912);
        var var167: Int = var158 >>> 1 ^ (-(var158 & 1) & -306674912);
        var var180: Int = var98 >>> 8 ^ var167 >>> 1 ^ (-(var167 & 1) & -306674912);
        var var181: Int = var180;
        var var188: Int = var180 ^ cast(id.charCodeAt(2), Int) & 255;
        var var196: Int = var188 >>> 1 ^ (-(var188 & 1) & -306674912);
        var var205: Int = var196 >>> 1 ^ (-(var196 & 1) & -306674912);
        var var214: Int = var205 >>> 1 ^ (-(var205 & 1) & -306674912);
        var var223: Int = var214 >>> 1 ^ (-(var214 & 1) & -306674912);
        var var232: Int = var223 >>> 1 ^ (-(var223 & 1) & -306674912);
        var var241: Int = var232 >>> 1 ^ (-(var232 & 1) & -306674912);
        var var250: Int = var241 >>> 1 ^ (-(var241 & 1) & -306674912);
        var var263: Int = var181 >>> 8 ^ var250 >>> 1 ^ (-(var250 & 1) & -306674912);
        var var264: Int = var263;
        var var271: Int = var263 ^ cast(id.charCodeAt(3), Int) & 255;
        var var279: Int = var271 >>> 1 ^ (-(var271 & 1) & -306674912);
        var var288: Int = var279 >>> 1 ^ (-(var279 & 1) & -306674912);
        var var297: Int = var288 >>> 1 ^ (-(var288 & 1) & -306674912);
        var var306: Int = var297 >>> 1 ^ (-(var297 & 1) & -306674912);
        var var315: Int = var306 >>> 1 ^ (-(var306 & 1) & -306674912);
        var var324: Int = var315 >>> 1 ^ (-(var315 & 1) & -306674912);
        var var333: Int = var324 >>> 1 ^ (-(var324 & 1) & -306674912);
        var var347: Int = var264 >>> 8 ^ var333 >>> 1 ^ (-(var333 & 1) & -306674912);
        var dataLength: Int = data.length;
        var bytesDataImpl: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess data.b), data.length);
        for (var352 in 0...dataLength) {
            var361 = (var347 ^ bytesDataImpl.bytes[var352] & 255) >>> 1 ^ (-(var355 & 1) & -306674912);
            var362 = var361;
            var370 = var361 >>> 1 ^ (-(var361 & 1) & -306674912);
            var371 = var370;
            var379 = var370 >>> 1 ^ (-(var370 & 1) & -306674912);
            var380 = var379;
            var388 = var379 >>> 1 ^ (-(var379 & 1) & -306674912);
            var389 = var388;
            var397 = var388 >>> 1 ^ (-(var388 & 1) & -306674912);
            var398 = var397;
            var406 = var397 >>> 1 ^ (-(var397 & 1) & -306674912);
            var407 = var406;
            var415 = var406 >>> 1 ^ (-(var406 & 1) & -306674912);
            var347 = var347 >>> 8 ^ var415 >>> 1 ^ (-(var415 & 1) & -306674912);
        }
        this.o.writeInt32(var347 ^ -1);
    }
}
