package hxd.res;

import format.gif.Reader as Pkg_format_gif_Reader;
import format.gif.Tools as Pkg_format_gif_Tools;
import format.gif.Version as Pkg_format_gif_Version;
import format.tga.ImageOrigin as Pkg_format_tga_ImageOrigin;
import format.tga.ImageType as Pkg_format_tga_ImageType;
import format.tga.Reader as Pkg_format_tga_Reader;

class Image extends hxd.res.Resource {
    public static var ALLOW_NPOT: Bool = true;
    public static var DEFAULT_FILTER: h3d.mat.Filter = h3d.mat.Filter.Linear;
    public static var DEFAULT_ASYNC: Bool = false;
    public static var ENABLE_AUTO_WATCH: Bool = true;

    public var tex: h3d.mat.Texture;
    public var inf: { var bc: Int; var format: Int; var height: Int; var width: Int; };

    public function new(entry: hxd.fs.FileEntry) {
        super(entry);
    }

    public static function decodePNG(src: haxe.io.Bytes, width: Int, height: Int, fmt: hxd.PixelFormat, flipY: Bool): hxd.Pixels {
        var ifmt: Int;
        var var29: hl.Bytes;
        var var16: hl.Bytes;
        switch (fmt) {
            case ARGB:
                ifmt = 10;
            case BGRA:
                ifmt = 8;
            case RGBA:
                ifmt = 7;
            default:
                fmt = hxd.PixelFormat.BGRA;
                ifmt = 8;
        }
        var dst: haxe.io.Bytes = haxe.io.Bytes.alloc(width * height * 4);
        var bytesDataImpl: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess src.b), src.length);
        if (bytesDataImpl == null) {
            var29 = null;
        } else {
            var29 = bytesDataImpl.bytes;
        }
        var srcLength: Int = src.length;
        var bytesDataImpl2: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess dst.b), dst.length);
        if (bytesDataImpl2 == null) {
            var16 = null;
        } else {
            var16 = bytesDataImpl2.bytes;
        }
        if (!hl.Format.decodePNG(var29, srcLength, var16, width, height, width * 4, cast ifmt, (flipY ? 1 : 0))) {
            return null;
        }
        var pix: hxd.Pixels = new hxd.Pixels(width, height, dst, fmt);
        if (flipY) {
            pix.flags = pix.flags | 4;
        }
        return pix;
    }

    public static function decodeJPG(src: haxe.io.Bytes, width: Int, height: Int, fmt: hxd.PixelFormat, flipY: Bool): hxd.Pixels {
        var ifmt: Int;
        var var29: hl.Bytes;
        var var16: hl.Bytes;
        switch (fmt) {
            case ARGB:
                ifmt = 10;
            case BGRA:
                ifmt = 8;
            case RGBA:
                ifmt = 7;
            default:
                fmt = hxd.PixelFormat.BGRA;
                ifmt = 8;
        }
        var dst: haxe.io.Bytes = haxe.io.Bytes.alloc(width * height * 4);
        var bytesDataImpl: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess src.b), src.length);
        if (bytesDataImpl == null) {
            var29 = null;
        } else {
            var29 = bytesDataImpl.bytes;
        }
        var srcLength: Int = src.length;
        var bytesDataImpl2: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess dst.b), dst.length);
        if (bytesDataImpl2 == null) {
            var16 = null;
        } else {
            var16 = bytesDataImpl2.bytes;
        }
        if (!hl.Format.decodeJPG(var29, srcLength, var16, width, height, width * 4, cast ifmt, (flipY ? 1 : 0))) {
            return null;
        }
        var pix: hxd.Pixels = new hxd.Pixels(width, height, dst, fmt);
        if (flipY) {
            pix.flags = pix.flags | 4;
        }
        return pix;
    }

    public function getFormat(): Int {
        this.getSize();
        return this.inf.format;
    }

    public function getSize(): { var height: Int; var width: Int; } {
        var head: Int = 0;
        var format_: Int;
        var readUInt162: Int;
        var len: Int;
        var prec: Int;
        var dataLen: Int;
        if (this.inf != null) {
            return this.inf;
        }
        var f: hxd.fs.FileInput = new hxd.fs.FileInput(this.entry);
        var width: Int = 0;
        var height: Int = 0;
        var bc: Int = 0;
        try {
            head = f.readUInt16();
        } catch (var3:Dynamic) {
            var check: Bool = Std.is(var3, haxe.io.Eof);
            if (!check) {
                throw var3;
            }
            var3;
            head = 0;
        }
        if (head != 18759) {
            if (head != 20617) {
                if (head != 55551) {
                    if (this.entry.get_extension() == "tga") {
                        format_ = 3;
                        f.skip(10);
                        width = f.readUInt16();
                        height = f.readUInt16();
                    } else {
                        throw "Unsupported texture format " + this.entry.get_path();
                    }
                } else {
                    format_ = 0;
                    f.bigEndian = true;
                    while (true) {
                        readUInt162 = f.readUInt16();
                        if (readUInt162 != 65472 && readUInt162 != 65473 && readUInt162 != 65474) {
                            f.skip(f.readUInt16() - 2);
                        } else {
                            len = f.readUInt16();
                            prec = f.readByte();
                            height = f.readUInt16();
                            width = f.readUInt16();
                            break;
                        }
                    }
                }
            } else {
                format_ = 1;
                f.bigEndian = true;
                f.skip(6);
                while (true) {
                    dataLen = f.readInt32();
                    if (f.readInt32() == 1229472850) {
                        width = f.readInt32();
                        height = f.readInt32();
                        break;
                    }
                    f.skip(dataLen + 4);
                }
            }
        } else {
            format_ = 2;
            f.readInt32();
            width = f.readUInt16();
            height = f.readUInt16();
        }
        f.close();
        this.inf = { width: width, height: height, format: format_, bc: bc };
        return this.inf;
    }

    public function getPixels(fmt: hxd.PixelFormat, flipY: Null<Bool>): hxd.Pixels {
        var bytes: haxe.io.Bytes;
        var pixels: hxd.Pixels = cast null;
        var c: Int;
        this.getSize();
        var infFormat: Int = this.inf.format;
        switch (infFormat) {
            case 0:
                bytes = this.entry.getBytes();
                if (fmt == null) {
                    fmt = hxd.PixelFormat.BGRA;
                }
                pixels = hxd.res.Image.decodeJPG(bytes, this.inf.width, this.inf.height, fmt, cast(flipY, Bool));
                if (pixels == null) {
                    throw "Failed to decode JPG " + this.entry.get_path();
                }
            case 1:
                bytes = this.entry.getBytes();
                if (fmt == null) {
                    fmt = hxd.PixelFormat.BGRA;
                }
                pixels = hxd.res.Image.decodePNG(bytes, this.inf.width, this.inf.height, fmt, cast(flipY, Bool));
                if (pixels == null) {
                    throw "Failed to decode PNG " + this.entry.get_path();
                }
            case 2:
                bytes = this.entry.getBytes();
                var gif: { var blocks: haxe.ds.List<Dynamic>; var globalColorTable: haxe.io.Bytes; var logicalScreenDescriptor: { var backgroundColorIndex: Int; var colorResolution: Int; var globalColorTableSize: Int; var hasGlobalColorTable: Bool; var height: Int; var pixelAspectRatio: Float; var sorted: Bool; var width: Int; }; var version: Pkg_format_gif_Version; } = (new Pkg_format_gif_Reader(new haxe.io.BytesInput(bytes, null, null))).read();
                pixels = new hxd.Pixels(this.inf.width, this.inf.height, Pkg_format_gif_Tools.extractFullBGRA(gif, 0), hxd.PixelFormat.BGRA);
            case 3:
                bytes = this.entry.getBytes();
                var r: { var colorMapData: Array<Int>; var developerData: Dynamic; var header: { var alphaChannelBits: Int; var bitsPerPixel: Int; var colorMapEntrySize: Int; var colorMapFirstIndex: Int; var colorMapLength: Int; var colorMapType: Int; var height: Int; var imageOrigin: Pkg_format_tga_ImageOrigin; var imageType: Pkg_format_tga_ImageType; var width: Int; var xOrigin: Int; var yOrigin: Int; }; var imageData: Array<Int>; var imageId: String; } = (new Pkg_format_tga_Reader(new haxe.io.BytesInput(bytes, null, null))).read();
                if (r.header.imageType != Pkg_format_tga_ImageType.UncompressedTrueColor || r.header.bitsPerPixel != 32) {
                    throw 'Not supported ${Std.string(r.header.imageType)}/${r.header.bitsPerPixel}';
                }
                var w: Int = r.header.width;
                var h: Int = r.header.height;
                pixels = hxd.Pixels.alloc(w, h, hxd.PixelFormat.ARGB);
                var access: hxd.Pixels = hxd.Pixels.PixelsARGB.fromPixels(pixels);
                var p: Int = 0;
                for (y in 0...h) {
                    for (x in 0...w) {
                        c = r.imageData[x + y * w];
                        access.bytes.setInt32((x + y * access.width << 2) + access.offset, c >>> 24 | (c >> 8 & 65280) | (c << 8 & 16711680) | c << 24);
                    }
                }
                var var110: Int = Type.enumIndex(r.header.imageOrigin);
                switch (var110) {
                    case 0:
                        pixels.flags = pixels.flags | 4;
                    case 2:
                    default:
                        throw "Not supported " + Std.string(r.header.imageOrigin);
                }
        }
        if (fmt != null) {
            pixels.convert(fmt);
        }
        if (flipY != null) {
            pixels.setFlip(cast(flipY, Bool));
        }
        return pixels;
    }

    public function watchCallb(): Void {
        var w: Int = this.inf.width;
        var h: Int = this.inf.height;
        this.inf = null;
        var s: { var height: Int; var width: Int; } = this.getSize();
        if (w != s.width || h != s.height) {
            this.tex.resize(w, h);
        }
        this.tex.realloc = null;
        this.loadTexture();
    }

    public function loadTexture(): Void {
        this.getFormat();
        if (!hxd.res.Image.DEFAULT_ASYNC) {
            var load: Array<(Void -> Void)> = [null];
            var var18: (Void -> Void) = () -> {
        var pixelsHeight: Int = 0;
        var tex3: h3d.mat.Texture = cast null;
        try {
            this.tex.alloc();
            var pixels: hxd.Pixels = this.getPixels(this.tex.format, null);
            var pixelsWidth: Int = pixels.width;
            var tex2: h3d.mat.Texture = this.tex;
            if (pixelsWidth == tex2.width) {
                pixelsHeight = pixels.height;
                tex3 = this.tex;
                if (pixelsHeight != tex3.height) {
                    pixels.makeSquare(null);
                }
            } else {
                pixels.makeSquare(null);
            }
            this.tex.uploadPixels(pixels);
            pixels.dispose();
            this.tex.realloc = this.loadTexture;
            if (hxd.res.Image.ENABLE_AUTO_WATCH) {
                this.watch(this.watchCallb);
            }
            return;
        } catch (var1:Dynamic) {
            Sys.sleep(0.1);
            load[0]();
            return;
        }
        return;
    };
            load[0] = var18;
            if (this.entry.get_isAvailable()) {
                load[0]();
            } else {
                this.entry.load(load[0]);
            }
        } else {
            var tex4: h3d.mat.Texture = this.tex;
            tex4.flags = tex4.flags | 512;
            this.entry.loadBitmap(function(bmp: hxd.BitmapData) {
        bmp = (bmp : hxd.fs.LoadedBitmap.LoadedBitmap).toBitmap();
        this.tex.alloc();
        if (bmp.data.width == this.tex.width && bmp.data.height == this.tex.height) {
            this.tex.uploadBitmap(bmp);
        } else {
            var pixels: hxd.Pixels = bmp.getPixels();
            pixels.makeSquare(null);
            this.tex.uploadPixels(pixels);
            pixels.dispose();
        }
        bmp.data = null;
        this.tex.realloc = this.loadTexture;
        var arg0Tex: h3d.mat.Texture = this.tex;
        arg0Tex.flags = arg0Tex.flags & -513;
        if (this.tex.waitLoads != null) {
            var arr: Array<Dynamic> = this.tex.waitLoads;
            this.tex.waitLoads = null;
            for (f in arr) {
                f();
            }
        }
        if (hxd.res.Image.ENABLE_AUTO_WATCH) {
            this.watch(this.watchCallb);
        }
    });
        }
    }

    public function toTexture(): h3d.mat.Texture {
        if (this.tex != null) {
            return this.tex;
        }
        this.getSize();
        var width: Int = this.inf.width;
        var height: Int = this.inf.height;
        if (!hxd.res.Image.ALLOW_NPOT) {
            var tw: Int = 1;
            var th: Int = 1;
            while (tw < width) {
                tw = tw << 1;
            }
            while (th < height) {
                th = th << 1;
            }
            width = tw;
            height = th;
        }
        var format_: hxd.PixelFormat = h3d.mat.Texture.nativeFormat;
        this.tex = new h3d.mat.Texture(width, height, [h3d.mat.TextureFlags.NoAlloc], format_, null);
        if (hxd.res.Image.DEFAULT_FILTER != h3d.mat.Filter.Linear) {
            this.tex.set_filter(hxd.res.Image.DEFAULT_FILTER);
        }
        this.tex.setName(this.entry.get_path());
        this.loadTexture();
        return this.tex;
    }

    public function toTile(): h2d.Tile {
        var size: { var height: Int; var width: Int; } = this.getSize();
        return h2d.Tile.fromTexture(this.toTexture()).sub(0, 0, size.width, size.height);
    }
}
