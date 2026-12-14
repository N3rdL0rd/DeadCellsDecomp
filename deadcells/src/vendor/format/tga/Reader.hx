package format.tga;

import format.tga.ImageOrigin as Pkg_format_tga_ImageOrigin;
import format.tga.ImageType as Pkg_format_tga_ImageType;

class Reader {
    public var i: haxe.io.Input;

    public function new(i: haxe.io.Input) {
        this.i = i;
        i.bigEndian = false;
    }

    public function read(): { var colorMapData: Array<Int>; var developerData: Dynamic; var header: { var alphaChannelBits: Int; var bitsPerPixel: Int; var colorMapEntrySize: Int; var colorMapFirstIndex: Int; var colorMapLength: Int; var colorMapType: Int; var height: Int; var imageOrigin: Pkg_format_tga_ImageOrigin; var imageType: Pkg_format_tga_ImageType; var width: Int; var xOrigin: Int; var yOrigin: Int; }; var imageData: Array<Int>; var imageId: String; } {
        var id: String;
        var idLength: Int = this.i.readByte();
        var header: { var alphaChannelBits: Int; var bitsPerPixel: Int; var colorMapEntrySize: Int; var colorMapFirstIndex: Int; var colorMapLength: Int; var colorMapType: Int; var height: Int; var imageOrigin: Pkg_format_tga_ImageOrigin; var imageType: Pkg_format_tga_ImageType; var width: Int; var xOrigin: Int; var yOrigin: Int; } = this.readHeader();
        if (idLength == 0) {
            id = "";
        } else {
            id = this.i.readString(idLength, null);
        }
        var colorMap: Array<Int> = this.readColorMapData(header);
        return { header: header, imageId: id, colorMapData: colorMap, imageData: this.readImageData(header, colorMap), developerData: null };
    }

    public function readHeader(): { var alphaChannelBits: Int; var bitsPerPixel: Int; var colorMapEntrySize: Int; var colorMapFirstIndex: Int; var colorMapLength: Int; var colorMapType: Int; var height: Int; var imageOrigin: Pkg_format_tga_ImageOrigin; var imageType: Pkg_format_tga_ImageType; var width: Int; var xOrigin: Int; var yOrigin: Int; } {
        var colorMapType: Int = this.i.readByte();
        var dataId: Int = this.i.readByte();
        var dataType: Pkg_format_tga_ImageType = switch (dataId) {
            case 0: Pkg_format_tga_ImageType.NoImage;
            case 1: Pkg_format_tga_ImageType.UncompressedColorMapped;
            case 2: Pkg_format_tga_ImageType.UncompressedTrueColor;
            case 3: Pkg_format_tga_ImageType.UncompressedBlackAndWhite;
            case 9: Pkg_format_tga_ImageType.RunLengthColorMapped;
            case 10: Pkg_format_tga_ImageType.RunLengthTrueColor;
            case 11: Pkg_format_tga_ImageType.RunLengthBlackAndWhite;
            default: Pkg_format_tga_ImageType.Unknown(dataId);
        }
        var colorMapOrigin: Int = this.i.readInt16();
        var colorMapLength: Int = this.i.readInt16();
        var colorMapDepth: Int = this.i.readByte();
        var xOrigin: Int = this.i.readInt16();
        var yOrigin: Int = this.i.readInt16();
        var width: Int = this.i.readInt16();
        var height: Int = this.i.readInt16();
        var depth: Int = this.i.readByte();
        var descriptor: Int = this.i.readByte();
        var var14: Int = descriptor & 48;
        var origin: Pkg_format_tga_ImageOrigin = switch (var14) {
            case 16: Pkg_format_tga_ImageOrigin.BottomRight;
            case 32: Pkg_format_tga_ImageOrigin.TopLeft;
            case 48: Pkg_format_tga_ImageOrigin.TopRight;
            default: Pkg_format_tga_ImageOrigin.BottomLeft;
        }
        return { colorMapType: colorMapType, imageType: dataType, colorMapFirstIndex: colorMapOrigin, colorMapLength: colorMapLength, colorMapEntrySize: colorMapDepth, xOrigin: xOrigin, yOrigin: yOrigin, width: width, height: height, bitsPerPixel: depth, alphaChannelBits: descriptor & 15, imageOrigin: origin };
    }

    public function readColorMapData(header: { var alphaChannelBits: Int; var bitsPerPixel: Int; var colorMapEntrySize: Int; var colorMapFirstIndex: Int; var colorMapLength: Int; var colorMapType: Int; var height: Int; var imageOrigin: Pkg_format_tga_ImageOrigin; var imageType: Pkg_format_tga_ImageType; var width: Int; var xOrigin: Int; var yOrigin: Int; }): Array<Int> {
        if (header.colorMapType == 0) {
            return null;
        }
        return this.readPixels(header.colorMapEntrySize, header.colorMapLength, header.alphaChannelBits, false);
    }

    public function readImageData(header: { var alphaChannelBits: Int; var bitsPerPixel: Int; var colorMapEntrySize: Int; var colorMapFirstIndex: Int; var colorMapLength: Int; var colorMapType: Int; var height: Int; var imageOrigin: Pkg_format_tga_ImageOrigin; var imageType: Pkg_format_tga_ImageType; var width: Int; var xOrigin: Int; var yOrigin: Int; }, colorMap: Array<Int>): Array<Int> {
        var var3: Int = Type.enumIndex(header.imageType);
        switch (var3) {
            case 0:
                return null;
            case 1:
                return this.readIndexes(header.bitsPerPixel, header.width * header.height, colorMap, header.colorMapFirstIndex, false);
            case 2:
                return this.readPixels(header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, false);
            case 3:
                return this.readMono(header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, false);
            case 4:
                return this.readIndexes(header.bitsPerPixel, header.width * header.height, colorMap, header.colorMapFirstIndex, true);
            case 5:
                return this.readPixels(header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, true);
            case 6:
                return this.readMono(header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, true);
            default:
                throw "Unsupported image data type!";
        }
    }

    public function readPixels(bitsPerPixel: Int, amount: Int, alphaChannelBits: Int, rle: Bool): Array<Int> {
        var readEntry: (Void -> Int);
        var parsePixel: ((Int, Bool) -> Int);
        var i: Int;
        var rleChunk: Int;
        var pixel: Int;
        var var50: Int;
        var var57: Int;
        var var5: Array<Int> = ([] : Array<Int>);
        if (amount > 0) {
            var5[amount - 1] = cast(null, Int);
        }
        var list: Array<Int> = var5;
        var alpha: Bool = alphaChannelBits != 0;
        var bitFieldSize: Int = Std.int(bitsPerPixel / 3);
        if (bitFieldSize > 8) {
            bitFieldSize = 8;
        }
        switch (bitsPerPixel) {
            case 8:
                readEntry = this.i.readByte;
                parsePixel = this.parsePixel1;
            case 16:
                readEntry = this.i.readUInt16;
                parsePixel = this.parsePixel2;
            case 24:
                readEntry = this.i.readUInt24;
                parsePixel = this.parsePixel3;
            case 32:
                readEntry = this.i.readInt32;
                parsePixel = this.parsePixel4;
            default:
                throw "Unsupported bits per pixels amount!";
        }
        if (rle) {
            i = 0;
            while (i < amount) {
                rleChunk = this.i.readByte();
                if (rleChunk & 128 != 0) {
                    rleChunk = rleChunk & 127;
                    pixel = parsePixel(readEntry(), alpha);
                    while (rleChunk >= 0) {
                        var50 = i;
                        i++;
                        list[var50] = pixel;
                        rleChunk--;
                    }
                } else {
                    rleChunk = rleChunk & 127;
                    while (rleChunk >= 0) {
                        var57 = i;
                        i++;
                        list[var57] = parsePixel(readEntry(), alpha);
                        rleChunk--;
                    }
                }
            }
        } else {
            for (i in 0...amount) {
                list[i] = parsePixel(readEntry(), alpha);
            }
        }
        return list;
    }

    public function readMono(bitsPerPixel: Int, amount: Int, alphaChannelBits: Int, rle: Bool): Array<Int> {
        var readEntry: (Void -> Int);
        var parsePixel: ((Int, Bool) -> Int);
        var i: Int;
        var rleChunk: Int;
        var pixel: Int;
        var var42: Int;
        var var49: Int;
        var var5: Array<Int> = ([] : Array<Int>);
        if (amount > 0) {
            var5[amount - 1] = cast(null, Int);
        }
        var list: Array<Int> = var5;
        var alpha: Bool = alphaChannelBits != 0;
        switch (bitsPerPixel) {
            case 8:
                readEntry = this.i.readByte;
                parsePixel = this.parsePixel1;
            case 16:
                readEntry = this.i.readUInt16;
                parsePixel = this.parsePixelGreyAlpha;
            default:
                throw "Unsupported bits per pixels amount!";
        }
        if (rle) {
            i = 0;
            while (i < amount) {
                rleChunk = this.i.readByte();
                if (rleChunk & 128 != 0) {
                    rleChunk = rleChunk & 127;
                    pixel = parsePixel(readEntry(), alpha);
                    while (rleChunk >= 0) {
                        var42 = i;
                        i++;
                        list[var42] = pixel;
                        rleChunk--;
                    }
                } else {
                    rleChunk = rleChunk & 127;
                    while (rleChunk >= 0) {
                        var49 = i;
                        i++;
                        list[var49] = parsePixel(readEntry(), alpha);
                        rleChunk--;
                    }
                }
            }
        } else {
            for (i in 0...amount) {
                list[i] = parsePixel(readEntry(), alpha);
            }
        }
        return list;
    }

    public function readIndexes(bitsPerPixel: Int, amount: Int, colorMap: Array<Int>, offset: Int, rle: Bool): Array<Int> {
        var readEntry: (Void -> Int);
        var i: Int;
        var rleChunk: Int;
        var pixel: Int;
        var var47: Int;
        var var54: Int;
        var var6: Array<Int> = ([] : Array<Int>);
        if (amount > 0) {
            var6[amount - 1] = cast(null, Int);
        }
        var list: Array<Int> = var6;
        switch (bitsPerPixel) {
            case 8:
                readEntry = this.i.readByte;
            case 16:
                readEntry = this.i.readUInt16;
            case 24:
                readEntry = this.i.readUInt24;
            case 32:
                readEntry = this.i.readInt32;
            default:
                throw "Unsupported bits per pixels amount!";
        }
        if (rle) {
            i = 0;
            while (i < amount) {
                rleChunk = this.i.readByte();
                if (rleChunk & 128 != 0) {
                    rleChunk = rleChunk & 127;
                    pixel = colorMap[offset + readEntry()];
                    while (rleChunk >= 0) {
                        var47 = i;
                        i++;
                        list[var47] = pixel;
                        rleChunk--;
                    }
                } else {
                    rleChunk = rleChunk & 127;
                    while (rleChunk >= 0) {
                        var54 = i;
                        i++;
                        list[var54] = colorMap[offset + readEntry()];
                        rleChunk--;
                    }
                }
            }
        } else {
            for (i in 0...amount) {
                list[i] = colorMap[offset + readEntry()];
            }
        }
        return list;
    }

    public function parsePixel1(value: Int, alpha: Bool): Int {
        return value << 16 | value << 8 | value;
    }

    public function parsePixelGreyAlpha(value: Int, alpha: Bool): Int {
        return (alpha ? (value & 65280) << 16 : 0) | this.parsePixel1(value & 255, false);
    }

    public function parsePixel2(value: Int, alpha: Bool): Int {
        return (alpha ? (value & 32768 == 1 ? -16777216 : 0) : 0) | Std.int(((value & 31744) >> 10) / 31.0 * 255.0) << 16 | Std.int(((value & 992) >> 5) / 31.0 * 255.0) << 8 | Std.int((value & 31) / 31.0 * 255.0);
    }

    public function parsePixel3(value: Int, alpha: Bool): Int {
        return value;
    }

    public function parsePixel4(value: Int, alpha: Bool): Int {
        return value;
    }
}
