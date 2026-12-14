package format.gif;

import format.gif.ApplicationExtension as Pkg_format_gif_ApplicationExtension;
import format.gif.Block as Pkg_format_gif_Block;
import format.gif.DisposalMethod as Pkg_format_gif_DisposalMethod;
import format.gif.Extension as Pkg_format_gif_Extension;
import format.gif.Version as Pkg_format_gif_Version;

class Reader {
    public var i: haxe.io.Input;

    public function new(i: haxe.io.Input) {
        this.i = i;
        i.bigEndian = false;
    }

    public function read(): { var blocks: haxe.ds.List<Dynamic>; var globalColorTable: haxe.io.Bytes; var logicalScreenDescriptor: { var backgroundColorIndex: Int; var colorResolution: Int; var globalColorTableSize: Int; var hasGlobalColorTable: Bool; var height: Int; var pixelAspectRatio: Float; var sorted: Bool; var width: Int; }; var version: Pkg_format_gif_Version; } {
        var b: Pkg_format_gif_Block;
        var b1: Int = 71;
        if (this.i.readByte() != b1) {
            throw "Invalid header";
        }
        b1 = 73;
        if (this.i.readByte() != b1) {
            throw "Invalid header";
        }
        b1 = 70;
        if (this.i.readByte() != b1) {
            throw "Invalid header";
        }
        var gifVer: String = this.i.readString(3, null);
        var version: Pkg_format_gif_Version = Pkg_format_gif_Version.GIF89a;
        version = switch (gifVer) {
            case "87a": Pkg_format_gif_Version.GIF87a;
            case "89a": Pkg_format_gif_Version.GIF89a;
            default: Pkg_format_gif_Version.Unknown(gifVer);
        }
        var width: Int = this.i.readUInt16();
        var height: Int = this.i.readUInt16();
        var packedField: Int = this.i.readByte();
        var bgIndex: Int = this.i.readByte();
        var pixelAspectRatio: Float = this.i.readByte();
        if (pixelAspectRatio != 0.0) {
            pixelAspectRatio = (pixelAspectRatio + 15.0) / 64.0;
        } else {
            pixelAspectRatio = 1.0;
        }
        var var17: { var backgroundColorIndex: Int; var colorResolution: Int; var globalColorTableSize: Int; var hasGlobalColorTable: Bool; var height: Int; var pixelAspectRatio: Float; var sorted: Bool; var width: Int; } = { width: width, height: height, hasGlobalColorTable: packedField & 128 == 128, colorResolution: (packedField & 112) >>> 4, sorted: packedField & 8 == 8, globalColorTableSize: 2 << (packedField & 7), backgroundColorIndex: bgIndex, pixelAspectRatio: pixelAspectRatio };
        var gct: haxe.io.Bytes = null;
        if (var17.hasGlobalColorTable) {
            gct = this.readColorTable(var17.globalColorTableSize);
        }
        var blocks: haxe.ds.List<Dynamic> = new haxe.ds.List<Dynamic>();
        while (true) {
            b = this.readBlock();
            blocks.add(b);
            if (b == Pkg_format_gif_Block.BEOF) {
                break;
            }
        }
        return { version: version, logicalScreenDescriptor: var17, globalColorTable: gct, blocks: blocks };
    }

    public function readBlock(): Pkg_format_gif_Block {
        var blockID: Int = this.i.readByte();
        switch (blockID) {
            case 33:
                return this.readExtension();
            case 44:
                return this.readImage();
            case 59:
                return Pkg_format_gif_Block.BEOF;
            default:
                return Pkg_format_gif_Block.BEOF;
        }
    }

    public function readImage(): Pkg_format_gif_Block {
        var x: Int = this.i.readUInt16();
        var y: Int = this.i.readUInt16();
        var width: Int = this.i.readUInt16();
        var height: Int = this.i.readUInt16();
        var packed: Int = this.i.readByte();
        var localColorTable: Bool = packed & 128 == 128;
        var interlaced: Bool = packed & 64 == 64;
        var sorted: Bool = packed & 32 == 32;
        var localColorTableSize: Int = 2 << (packed & 7);
        var lct: haxe.io.Bytes = null;
        if (localColorTable) {
            lct = this.readColorTable(localColorTableSize);
        }
        return Pkg_format_gif_Block.BFrame({ x: x, y: y, width: width, height: height, localColorTable: localColorTable, interlaced: interlaced, sorted: sorted, localColorTableSize: localColorTableSize, pixels: this.readPixels(width, height, interlaced), colorTable: lct });
    }

    public function readPixels(width: Int, height: Int, interlaced: Bool): haxe.io.Bytes {
        var i: Int;
        var var23: Array<Int>;
        var newRecord: Array<Int>;
        var var75: Int;
        var var99: Int;
        var var112: Int;
        var input: haxe.io.Input = this.i;
        var pixelsCount: Int = width * height;
        var pixels: haxe.io.Bytes = haxe.io.Bytes.alloc(pixelsCount);
        var minCodeSize: Int = input.readByte();
        var blockSize: Int = input.readByte() - 1;
        var bits: Int = input.readByte();
        var bitsCount: Int = 8;
        var clearCode: Int = 1 << minCodeSize;
        var eoiCode: Int = clearCode + 1;
        var codeSize: Int = minCodeSize + 1;
        var codeSizeLimit: Int = 1 << codeSize;
        var codeMask: Int = codeSizeLimit - 1;
        var baseDict: Array<Array<Int>> = new Array();
        for (i in 0...clearCode) {
            var23 = [i];
            baseDict[i] = var23;
        }
        var dict: Array<Array<Int>> = new Array();
        var dictLen: Int = clearCode + 2;
        i = 0;
        var code: Int = 0;
        while (i < pixelsCount) {
            var last: Int = code;
            while (bitsCount < codeSize) {
                if (blockSize == 0) {
                    break;
                }
                var var47: Int = bits | input.readByte() << bitsCount;
                bits = var47;
                bitsCount += 8;
                blockSize--;
                if (blockSize == 0) {
                    blockSize = input.readByte();
                }
            }
            code = bits & codeMask;
            bits = bits >> codeSize;
            bitsCount -= codeSize;
            if (code == clearCode) {
                dict = cast baseDict.copy();
                dictLen = clearCode + 2;
                codeSize = minCodeSize + 1;
                codeSizeLimit = 1 << codeSize;
                codeMask = codeSizeLimit - 1;
            } else {
                if (code == eoiCode) {
                    break;
                }
                if (code < dictLen) {
                    if (last != clearCode) {
                        newRecord = dict[last].copy();
                        newRecord.push(dict[code][0]);
                        var75 = dictLen;
                        dictLen++;
                        dict[var75] = newRecord;
                    }
                } else {
                    if (code != dictLen) {
                        throw 'Invalid LZW code. Excepted: $dictLen, got: $code';
                    }
                    newRecord = dict[last].copy();
                    newRecord.push(newRecord[0]);
                    var99 = dictLen;
                    dictLen++;
                    dict[var99] = newRecord;
                }
                newRecord = dict[code];
                for (item in newRecord) {
                    var112 = i;
                    i++;
                    pixels.set(var112, item);
                }
                if (dictLen == codeSizeLimit && codeSize < 12) {
                    codeSize++;
                    codeSizeLimit = 1 << codeSize;
                    codeMask = codeSizeLimit - 1;
                }
            }
        }
        while (blockSize > 0) {
            input.readByte();
            blockSize--;
            if (blockSize == 0) {
                blockSize = input.readByte();
            }
        }
        while (i < pixelsCount) {
            var var122: Int = i;
            i++;
            pixels.set(var122, 0);
        }
        if (interlaced) {
            var buffer: haxe.io.Bytes = haxe.io.Bytes.alloc(pixelsCount);
            var offset: Int = this.deinterlace(pixels, buffer, 8, 0, 0, width, height);
            offset = this.deinterlace(pixels, buffer, 8, 4, offset, width, height);
            offset = this.deinterlace(pixels, buffer, 4, 2, offset, width, height);
            this.deinterlace(pixels, buffer, 2, 1, offset, width, height);
            pixels = buffer;
        }
        return pixels;
    }

    public function deinterlace(input: haxe.io.Bytes, output: haxe.io.Bytes, step: Int, y: Int, offset: Int, width: Int, height: Int): Int {
        while (y < height) {
            output.blit(y * width, input, offset, width);
            offset += width;
            y += step;
        }
        return offset;
    }

    public function readExtension(): Pkg_format_gif_Block {
        var subId: Int = this.i.readByte();
        switch (subId) {
            case 1:
                if (this.i.readByte() != 12) {
                    throw "Incorrect size of Plain Text Extension introducer block.";
                }
                var readUInt163: Int = this.i.readUInt16();
                var readUInt164: Int = this.i.readUInt16();
                var readUInt165: Int = this.i.readUInt16();
                var readUInt162: Int = this.i.readUInt16();
                var iReadByte: Int = this.i.readByte();
                var iReadByte2: Int = this.i.readByte();
                var iReadByte3: Int = this.i.readByte();
                var iReadByte4: Int = this.i.readByte();
                var bytesOutput2: haxe.io.BytesOutput = new haxe.io.BytesOutput();
                var alloc3: haxe.io.Bytes = haxe.io.Bytes.alloc(255);
                var var50: Int = this.i.readByte();
                while (var50 != 0) {
                    this.i.readBytes(alloc3, 0, var50);
                    bytesOutput2.writeBytes(alloc3, 0, var50);
                    var50 = this.i.readByte();
                }
                bytesOutput2.flush();
                var bytes2: haxe.io.Bytes = bytesOutput2.getBytes();
                bytesOutput2.close();
                return Pkg_format_gif_Block.BExtension(Pkg_format_gif_Extension.EText({ textGridX: readUInt163, textGridY: readUInt164, textGridWidth: readUInt165, textGridHeight: readUInt162, charCellWidth: iReadByte, charCellHeight: iReadByte2, textForegroundColorIndex: iReadByte3, textBackgroundColorIndex: iReadByte4, text: bytes2.toString() }));
            case 249:
                if (this.i.readByte() != 4) {
                    throw "Incorrect Graphic Control Extension block size!";
                }
                var packed: Int = this.i.readByte();
                var var69: Int = (packed & 28) >> 2;
                var disposalMethod: Pkg_format_gif_DisposalMethod = switch (var69) {
                    case 0: Pkg_format_gif_DisposalMethod.UNSPECIFIED;
                    case 1: Pkg_format_gif_DisposalMethod.NO_ACTION;
                    case 2: Pkg_format_gif_DisposalMethod.FILL_BACKGROUND;
                    case 3: Pkg_format_gif_DisposalMethod.RENDER_PREVIOUS;
                    default: Pkg_format_gif_DisposalMethod.UNDEFINED((packed & 28) >> 2);
                }
                var b: Pkg_format_gif_Block = Pkg_format_gif_Block.BExtension(Pkg_format_gif_Extension.EGraphicControl({ disposalMethod: disposalMethod, userInput: packed & 2 == 2, hasTransparentColor: packed & 1 == 1, delay: this.i.readUInt16(), transparentIndex: this.i.readByte() }));
                this.i.readByte();
                return b;
            case 254:
                var bytesOutput3: haxe.io.BytesOutput = new haxe.io.BytesOutput();
                var alloc4: haxe.io.Bytes = haxe.io.Bytes.alloc(255);
                var var92: Int = this.i.readByte();
                while (var92 != 0) {
                    this.i.readBytes(alloc4, 0, var92);
                    bytesOutput3.writeBytes(alloc4, 0, var92);
                    var92 = this.i.readByte();
                }
                bytesOutput3.flush();
                var bytes3: haxe.io.Bytes = bytesOutput3.getBytes();
                bytesOutput3.close();
                return Pkg_format_gif_Block.BExtension(Pkg_format_gif_Extension.EComment(bytes3.toString()));
            case 255:
                return this.readApplicationExtension();
            default:
                var bytesOutput: haxe.io.BytesOutput = new haxe.io.BytesOutput();
                var alloc2: haxe.io.Bytes = haxe.io.Bytes.alloc(255);
                var var26: Int = this.i.readByte();
                while (var26 != 0) {
                    this.i.readBytes(alloc2, 0, var26);
                    bytesOutput.writeBytes(alloc2, 0, var26);
                    var26 = this.i.readByte();
                }
                bytesOutput.flush();
                var bytes: haxe.io.Bytes = bytesOutput.getBytes();
                bytesOutput.close();
                return Pkg_format_gif_Block.BExtension(Pkg_format_gif_Extension.EUnknown(subId, bytes));
        }
    }

    public function readApplicationExtension(): Pkg_format_gif_Block {
        if (this.i.readByte() != 11) {
            throw "Incorrect size of Application Extension introducer block.";
        }
        var name: String = this.i.readString(8, null);
        var version: String = this.i.readString(3, null);
        var bytesOutput: haxe.io.BytesOutput = new haxe.io.BytesOutput();
        var alloc2: haxe.io.Bytes = haxe.io.Bytes.alloc(255);
        var var24: Int = this.i.readByte();
        while (var24 != 0) {
            this.i.readBytes(alloc2, 0, var24);
            bytesOutput.writeBytes(alloc2, 0, var24);
            var24 = this.i.readByte();
        }
        bytesOutput.flush();
        var data: haxe.io.Bytes = bytesOutput.getBytes();
        bytesOutput.close();
        if (name == "NETSCAPE" && version == "2.0" && data.get(0) == 1) {
            return Pkg_format_gif_Block.BExtension(Pkg_format_gif_Extension.EApplicationExtension(Pkg_format_gif_ApplicationExtension.AENetscapeLooping(data.get(1) | data.get(2) << 8)));
        }
        return Pkg_format_gif_Block.BExtension(Pkg_format_gif_Extension.EApplicationExtension(Pkg_format_gif_ApplicationExtension.AEUnknown(name, version, data)));
    }

    public function readColorTable(size: Int): haxe.io.Bytes {
        size *= 3;
        var output: haxe.io.Bytes = haxe.io.Bytes.alloc(size);
        var c: Int = 0;
        while (c < size) {
            output.set(c, this.i.readByte());
            output.set(c + 1, this.i.readByte());
            output.set(c + 2, this.i.readByte());
            c += 3;
        }
        return output;
    }
}
