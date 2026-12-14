package format.png;

import format.png.Chunk as Pkg_format_png_Chunk;
import format.png.Color as Pkg_format_png_Color;

class Reader {
    public var i: haxe.io.Input;
    public var checkCRC: Bool;

    public function new(i: haxe.io.Input) {
        this.i = i;
        i.bigEndian = true;
        this.checkCRC = true;
    }

    public function read(): haxe.ds.List<Pkg_format_png_Chunk> {
        var c: Pkg_format_png_Chunk;
        var b: Int = 137;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 80;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 78;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 71;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 13;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 10;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 26;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        b = 10;
        if (this.i.readByte() != b) {
            throw "Invalid header";
        }
        var l: haxe.ds.List<Pkg_format_png_Chunk> = new haxe.ds.List<Pkg_format_png_Chunk>();
        while (true) {
            c = this.readChunk();
            l.add(c);
            if (c == Pkg_format_png_Chunk.CEnd) {
                break;
            }
        }
        return l;
    }

    public function readHeader(i: haxe.io.Input): { var colbits: Int; var color: Pkg_format_png_Color; var height: Int; var interlaced: Bool; var width: Int; } {
        var color1: Pkg_format_png_Color;
        i.bigEndian = true;
        var width: Int = i.readInt32();
        var height: Int = i.readInt32();
        var colbits: Int = i.readByte();
        var color: Int = i.readByte();
        switch (color) {
            case 0:
                color1 = Pkg_format_png_Color.ColGrey(false);
            case 2:
                color1 = Pkg_format_png_Color.ColTrue(false);
            case 3:
                color1 = Pkg_format_png_Color.ColIndexed;
            case 4:
                color1 = Pkg_format_png_Color.ColGrey(true);
            case 6:
                color1 = Pkg_format_png_Color.ColTrue(true);
            default:
                throw 'Unknown color model $color:$colbits';
        }
        var compress: Int = i.readByte();
        var filter: Int = i.readByte();
        if (compress != 0 || filter != 0) {
            throw "Invalid header";
        }
        var interlace: Int = i.readByte();
        if (interlace != 0 && interlace != 1) {
            throw "Invalid header";
        }
        return { width: width, height: height, colbits: colbits, color: color1, interlaced: interlace == 1 };
    }

    public function readChunk(): Pkg_format_png_Chunk {
        var var370: Int;
        var var364: Int = 0;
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
        var var416: Int;
        var var424: Int;
        var dataLen: Int = this.i.readInt32();
        var id: String = this.i.readString(4, null);
        var data: haxe.io.Bytes = this.i.read(dataLen);
        var crc: Int = this.i.readInt32();
        if (this.checkCRC) {
            var var33: Int = -1 ^ cast(id.charCodeAt(0), Int) & 255;
            var var39: Int = var33 >>> 1 ^ (-(var33 & 1) & -306674912);
            var var48: Int = var39 >>> 1 ^ (-(var39 & 1) & -306674912);
            var var57: Int = var48 >>> 1 ^ (-(var48 & 1) & -306674912);
            var var66: Int = var57 >>> 1 ^ (-(var57 & 1) & -306674912);
            var var75: Int = var66 >>> 1 ^ (-(var66 & 1) & -306674912);
            var var84: Int = var75 >>> 1 ^ (-(var75 & 1) & -306674912);
            var var93: Int = var84 >>> 1 ^ (-(var84 & 1) & -306674912);
            var var106: Int = -1 >>> 8 ^ var93 >>> 1 ^ (-(var93 & 1) & -306674912);
            var var107: Int = var106;
            var var114: Int = var106 ^ cast(id.charCodeAt(1), Int) & 255;
            var var122: Int = var114 >>> 1 ^ (-(var114 & 1) & -306674912);
            var var131: Int = var122 >>> 1 ^ (-(var122 & 1) & -306674912);
            var var140: Int = var131 >>> 1 ^ (-(var131 & 1) & -306674912);
            var var149: Int = var140 >>> 1 ^ (-(var140 & 1) & -306674912);
            var var158: Int = var149 >>> 1 ^ (-(var149 & 1) & -306674912);
            var var167: Int = var158 >>> 1 ^ (-(var158 & 1) & -306674912);
            var var176: Int = var167 >>> 1 ^ (-(var167 & 1) & -306674912);
            var var189: Int = var107 >>> 8 ^ var176 >>> 1 ^ (-(var176 & 1) & -306674912);
            var var190: Int = var189;
            var var197: Int = var189 ^ cast(id.charCodeAt(2), Int) & 255;
            var var205: Int = var197 >>> 1 ^ (-(var197 & 1) & -306674912);
            var var214: Int = var205 >>> 1 ^ (-(var205 & 1) & -306674912);
            var var223: Int = var214 >>> 1 ^ (-(var214 & 1) & -306674912);
            var var232: Int = var223 >>> 1 ^ (-(var223 & 1) & -306674912);
            var var241: Int = var232 >>> 1 ^ (-(var232 & 1) & -306674912);
            var var250: Int = var241 >>> 1 ^ (-(var241 & 1) & -306674912);
            var var259: Int = var250 >>> 1 ^ (-(var250 & 1) & -306674912);
            var var272: Int = var190 >>> 8 ^ var259 >>> 1 ^ (-(var259 & 1) & -306674912);
            var var273: Int = var272;
            var var280: Int = var272 ^ cast(id.charCodeAt(3), Int) & 255;
            var var288: Int = var280 >>> 1 ^ (-(var280 & 1) & -306674912);
            var var297: Int = var288 >>> 1 ^ (-(var288 & 1) & -306674912);
            var var306: Int = var297 >>> 1 ^ (-(var297 & 1) & -306674912);
            var var315: Int = var306 >>> 1 ^ (-(var306 & 1) & -306674912);
            var var324: Int = var315 >>> 1 ^ (-(var315 & 1) & -306674912);
            var var333: Int = var324 >>> 1 ^ (-(var324 & 1) & -306674912);
            var var342: Int = var333 >>> 1 ^ (-(var333 & 1) & -306674912);
            var var356: Int = var273 >>> 8 ^ var342 >>> 1 ^ (-(var342 & 1) & -306674912);
            var dataLength: Int = data.length;
            var bytesDataImpl: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess data.b), data.length);
            for (var361 in 0...dataLength) {
                var370 = (var356 ^ bytesDataImpl.bytes[var361] & 255) >>> 1 ^ (-(var364 & 1) & -306674912);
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
                var416 = var415;
                var424 = var415 >>> 1 ^ (-(var415 & 1) & -306674912);
                var356 = var356 >>> 8 ^ var424 >>> 1 ^ (-(var424 & 1) & -306674912);
            }
            if (var356 ^ -1 != crc) {
                throw "CRC check failure";
            }
        }
        switch (id) {
            case "IDAT":
                return Pkg_format_png_Chunk.CData(data);
            case "IEND":
                return Pkg_format_png_Chunk.CEnd;
            case "IHDR":
                return Pkg_format_png_Chunk.CHeader(this.readHeader(new haxe.io.BytesInput(data, null, null)));
            case "PLTE":
                return Pkg_format_png_Chunk.CPalette(data);
            default:
                return Pkg_format_png_Chunk.CUnknown(id, data);
        }
    }
}
