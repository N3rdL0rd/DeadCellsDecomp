package h3d.impl;

class TextureCache {
    public var cache: Array<h3d.mat.Texture>;
    public var position: Int;
    public var defaultDepthBuffer: h3d.mat.DepthBuffer;
    public var ctx: h3d.impl.RenderContext;
    public var defaultFormat: hxd.PixelFormat;

    public function new(ctx: h3d.impl.RenderContext) {
        this.position = 0;
        this.ctx = ctx;
        this.cache = ([] : Array<h3d.mat.Texture>);
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        this.defaultFormat = h3d.mat.Texture.nativeFormat;
        this.defaultDepthBuffer = h3d.mat.DepthBuffer.getDefault();
    }

    public function begin(): Void {
        var t: h3d.mat.Texture;
        while (true) {
            if (this.position >= this.cache.length) {
                break;
            }
            t = this.cache.pop();
            if (t != null) {
                t.dispose();
            }
        }
        this.position = 0;
    }

    public function allocTarget(name: String, width: Int, height: Int, defaultDepth: Bool = true, format_: hxd.PixelFormat, flags: Array<h3d.mat.TextureFlags>): h3d.mat.Texture {
        var var29: Array<h3d.mat.TextureFlags>;
        var var23: h3d.mat.DepthBuffer;
        var t: h3d.mat.Texture = this.cache[this.position];
        if (format_ == null) {
            format_ = this.defaultFormat;
        }
        if (t == null || t.t == null && t.realloc == null || t.width != width || t.height != height || t.format != format_) {
            if (t != null) {
                t.dispose();
            }
            if (flags == null) {
                var29 = [h3d.mat.TextureFlags.Target];
            } else {
                var29 = flags;
            }
            t = new h3d.mat.Texture(width, height, var29, format_, null);
            this.cache[this.position] = t;
        }
        if (defaultDepth) {
            var23 = this.defaultDepthBuffer;
        } else {
            var23 = null;
        }
        t.depthBuffer = var23;
        t.setName(name);
        this.position++;
        return t;
    }

    public function dispose(): Void {
        for (t in this.cache) {
            t.dispose();
        }
        this.cache = ([] : Array<h3d.mat.Texture>);
    }
}
