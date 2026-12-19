package h3d.mat;

private enum __ClosureCtx_16144 {
    Ctx(arg0: Int, arg1: Null<Float>, arg2: h3d.mat.Texture);
}

class Texture {
    public static var UID: Int = 0;
    public static var nativeFormat: hxd.PixelFormat = hxd.PixelFormat.RGBA;

    public var t: { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; };
    public var mem: h3d.impl.ManagedBuffer.MemoryManager;
    public var id: Int;
    public var name: String;
    public var width: Int;
    public var height: Int;
    public var flags: Int;
    public var format: hxd.PixelFormat;
    public var lastFrame: Int;
    public var bits: Int;
    public var waitLoads: Array<() -> Void>;
    public var mipMap: h3d.mat.MipMap;
    public var filter: h3d.mat.Filter;
    public var wrap: h3d.mat.Wrap;
    public var realloc: (Void -> Void);
    public var depthBuffer: h3d.mat.DepthBuffer;

    public function new(w: Int, h: Int, flags: Array<h3d.mat.TextureFlags>, format_: hxd.PixelFormat, allocPos: { var __alloc: Int; }) {
        var var21: h3d.mat.MipMap;
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        this.mem = engine.mem;
        if (format_ == null) {
            format_ = h3d.mat.Texture.nativeFormat;
        }
        this.id = h3d.mat.Texture.UID = h3d.mat.Texture.UID + 1;
        this.format = format_;
        this.flags = 0;
        if (flags != null) {
            for (f in flags) {
                this.flags = this.flags | 1 << Type.enumIndex(f);
            }
        }
        var tw: Int = 1;
        var th: Int = 1;
        while (tw < w) {
            tw = tw << 1;
        }
        while (th < h) {
            th = th << 1;
        }
        if (tw != w || th != h) {
            this.flags = this.flags | 16;
        }
        if (this.flags & 1 != 0) {
            this.realloc = __anon_30760;
        }
        this.width = w;
        this.height = h;
        if (this.flags & 4 != 0) {
            var21 = h3d.mat.MipMap.Nearest;
        } else {
            var21 = h3d.mat.MipMap.None;
        }
        this.set_mipMap(var21);
        this.set_filter(h3d.mat.Filter.Linear);
        this.set_wrap(h3d.mat.Wrap.Clamp);
        this.bits = this.bits & 32767;
        if (this.flags & 32 == 0) {
            this.alloc();
        }
    }

    public static function defaultCubeTexture(): h3d.mat.Texture {
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        var t: h3d.mat.Texture = (cast engine.resCache.get(h3d.mat.Texture) : h3d.mat.Texture);
        if (t != null) {
            return t;
        }
        t = new h3d.mat.Texture(1, 1, [h3d.mat.TextureFlags.Cube], null, null);
        t.clear(2105376, 1.0, null);
        t.realloc = () -> t.clear(2105376, 1.0, null);
        engine.resCache.set(h3d.mat.Texture, t);
        return t;
    }

    public static function fromColor(color: Int, alpha: Null<Float>, allocPos: { var __alloc: Int; }): h3d.mat.Texture {
        var var3: Float;
        var var18: hl.Ref<Float>;
        if (alpha == null) {
            var3 = 1.0;
            var var1: Null<Float> = var3;
            alpha = var1;
        }
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        var3 = cast(alpha, Float);
        var3 *= 255.0;
        var aval: Int = Std.int(var3);
        if (aval < 0) {
            aval = 0;
        } else {
            if (aval > 255) {
                aval = 255;
            }
        }
        var key: Int = color & 16777215 | aval << 24;
        var t: h3d.mat.Texture = engine.textureColorCache.get(key);
        if (t != null) {
            return t;
        }
        t = new h3d.mat.Texture(1, 1, null, null, allocPos);
        if (alpha == null) {
            var18 = null;
        } else {
            var3 = cast(alpha, Float);
            var18 = new hl.Ref(var3);
        }
        t.clear(color, alpha, null);
        t.realloc = (__anon_30758).bind(__ClosureCtx_16144.Ctx(color, alpha, t));
        engine.textureColorCache.set(key, t);
        return t;
    }

    public static function fromPixels(pixels: hxd.Pixels, allocPos: { var __alloc: Int; }): h3d.mat.Texture {
        var t: h3d.mat.Texture = new h3d.mat.Texture(pixels.width, pixels.height, null, null, allocPos);
        t.uploadPixels(pixels);
        return t;
    }

    public function get_layerCount(): Int {
        return (this.flags & 2 != 0 ? 6 : 1);
    }

    public function alloc(): Void {
        if (this.t == null) {
            this.mem.allocTexture(this);
        }
    }

    public function isSRGB(): Bool {
        var var1: Int = Type.enumIndex(this.format);
        switch (var1) {
            case 14, 15:
            default:
                return false;
        }
        return true;
    }

    public function preventAutoDispose(): Void {
        this.lastFrame = 2147483647;
    }

    public function toString(): String {
        var str: String = this.name;
        if (this.name == null) {
            str = "Texture_" + this.id;
        }
        return str + "(" + this.width + "x" + this.height + ")";
    }

    public function setName(n: String): Void {
        this.name = n;
    }

    public function set_mipMap(m: h3d.mat.MipMap): h3d.mat.MipMap {
        this.bits = this.bits & -4 | Type.enumIndex(m);
        this.mipMap = m;
        return m;
    }

    public function set_filter(f: h3d.mat.Filter): h3d.mat.Filter {
        this.bits = this.bits & -25 | Type.enumIndex(f) << 3;
        this.filter = f;
        return f;
    }

    public function set_wrap(w: h3d.mat.Wrap): h3d.mat.Wrap {
        this.bits = this.bits & -193 | Type.enumIndex(w) << 6;
        this.wrap = w;
        return w;
    }

    public function resize(width: Int, height: Int): Void {
        this.dispose();
        var tw: Int = 1;
        var th: Int = 1;
        while (tw < width) {
            tw = tw << 1;
        }
        while (th < height) {
            th = th << 1;
        }
        if (tw == width && th == height) {
            this.flags = this.flags & -17;
        } else {
            this.flags = this.flags | 16;
        }
        this.width = width;
        this.height = height;
        if (this.flags & 32 == 0) {
            this.alloc();
        }
    }

    public function clear(color: Int, alpha: Float = 1.0, layer: Null<Int> = -1): Void {
        var tmp: Int;
        var i: Int;
        var var31: Int;
        var var13: Float;
        var layerCount: Int;
        this.alloc();
        if (this.flags & 1 == 0 && !true) {
            var p: hxd.Pixels = hxd.Pixels.alloc(this.width, this.height, h3d.mat.Texture.nativeFormat);
            var k: Int = 0;
            var b: Int = color & 255;
            var var51: Int = color >> 8 & 255;
            var r: Int = color >> 16 & 255;
            var a: Int = Std.int(alpha * 255.0);
            if (a < 0) {
                a = 0;
            } else {
                if (a > 255) {
                    a = 255;
                }
            }
            var var27: Int = Type.enumIndex(h3d.mat.Texture.nativeFormat);
            switch (var27) {
                case 1:
                    tmp = r;
                    r = b;
                    b = tmp;
                case 2:
                default:
                    throw "TODO";
            }
            i = 0;
            var var28: Int = this.width * this.height;
            while (i < var28) {
                i++;
                var31 = k;
                k++;
                p.bytes.set(var31, r);
                var31 = k;
                k++;
                p.bytes.set(var31, var51);
                var31 = k;
                k++;
                p.bytes.set(var31, b);
                var31 = k;
                k++;
                p.bytes.set(var31, a);
            }
            if (cast(layer, Int) < 0) {
                var28 = this.get_layerCount();
                for (i in 0...var28) {
                    this.uploadPixels(p, 0, i);
                }
            } else {
                this.uploadPixels(p, 0, layer);
            }
            p.dispose();
        } else {
            var engine: h3d.Engine = h3d.Engine.CURRENT;
            if (alpha < 0.0) {
                var13 = 0.0;
            } else {
                if (alpha > 1.0) {
                    var13 = 1.0;
                } else {
                    var13 = alpha;
                }
            }
            color = color | Std.int(var13 * 255.0) << 24;
            if (cast(layer, Int) < 0) {
                layerCount = this.get_layerCount();
                for (i in 0...layerCount) {
                    engine.pushTarget(this, i);
                    engine.clear(color, null, null);
                    engine.popTarget();
                }
            } else {
                engine.pushTarget(this, layer);
                engine.clear(color, null, null);
                engine.popTarget();
            }
        }
    }

    public function checkMipMapGen(mipLevel: Int, layer: Int): Void {
        if (mipLevel == 0 && this.flags & 4 != 0 && this.flags & 8 == 0 && (this.flags & 2 == 0 || layer == 5)) {
            this.mem.driver.generateMipMaps(this);
        }
    }

    public function uploadBitmap(bmp: hxd.BitmapData, mipLevel: Int = 0, layer: Int = 0): Void {
        this.alloc();
        var dataWidth: Int = bmp.data.width;
        var dataHeight: Int = bmp.data.height;
        if (dataWidth != this.width >> mipLevel || dataHeight != this.height >> mipLevel) {
            throw 'Invalid upload size : ${dataWidth}x$dataHeight should be ${(this.width >> mipLevel)}x${(this.height >> mipLevel)}';
        }
        this.mem.driver.uploadTextureBitmap(this, bmp, mipLevel, layer);
        this.flags = this.flags | 256;
        this.checkMipMapGen(mipLevel, layer);
    }

    public function uploadPixels(pixels: hxd.Pixels, mipLevel: Int = 0, layer: Int = 0): Void {
        this.alloc();
        var pixelsWidth: Int = pixels.width;
        var pixelsHeight: Int = pixels.height;
        if (pixelsWidth != this.width >> mipLevel || pixelsHeight != this.height >> mipLevel) {
            throw 'Invalid upload size : ${pixelsWidth}x$pixelsHeight should be ${(this.width >> mipLevel)}x${(this.height >> mipLevel)}';
        }
        this.mem.driver.uploadTexturePixels(this, pixels, mipLevel, layer);
        this.flags = this.flags | 256;
        this.checkMipMapGen(mipLevel, layer);
    }

    public function dispose(): Void {
        if (this.t != null) {
            this.mem.deleteTexture(this);
        }
    }

    public function capturePixels(face: Int = 0, mipLevel: Int = 0): hxd.Pixels {
        var old: Int = this.lastFrame;
        this.preventAutoDispose();
        var pix: hxd.Pixels = this.mem.driver.capturePixels(this, face, mipLevel);
        this.lastFrame = old;
        return pix;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }

    public static function __anon_30758(color: __ClosureCtx_16144): Void {
        (switch (color) { case __ClosureCtx_16144.Ctx(_, _, __param): __param; }).clear((switch (color) { case __ClosureCtx_16144.Ctx(__param, _, _): __param; }), (switch (color) { case __ClosureCtx_16144.Ctx(_, __param, _): __param; }), null);
    }

    public static function __anon_30760(): Void {
    }
}
