package h3d.pass;

@ignore("shader") class Blur extends h3d.pass.ScreenFx {
    public var cubeDir: Array<h3d.Matrix>;
    public var radius: Float;
    public var gain: Float;
    public var linear: Float;
    public var quality: Float;
    public var values: Array<Float>;
    public var offsets: Array<Float>;

    public function new(radius: Float = 1.0, gain: Float = 1.0, linear: Float = 0.0, quality: Float = 1.0) {
        var var10: hl.NativeArray<h3d.Matrix> = new hl.NativeArray<h3d.Matrix>(6);
        var var14: Array<Float> = [0.0, 0.0, -1.0, 0.0, 0.0, -1.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0];
        var10[0] = h3d.Matrix.L(var14);
        var var122: Array<Float> = [0.0, 0.0, 1.0, 0.0, 0.0, -1.0, 0.0, 0.0, -1.0, 0.0, 0.0, 0.0];
        var10[1] = h3d.Matrix.L(var122);
        var var177: Array<Float> = [1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 1.0, 0.0, 0.0];
        var10[2] = h3d.Matrix.L(var177);
        var var232: Array<Float> = [1.0, 0.0, 0.0, 0.0, 0.0, 0.0, -1.0, 0.0, 0.0, -1.0, 0.0, 0.0];
        var10[3] = h3d.Matrix.L(var232);
        var var287: Array<Float> = [1.0, 0.0, 0.0, 0.0, 0.0, -1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0];
        var10[4] = h3d.Matrix.L(var287);
        var var342: Array<Float> = [-1.0, 0.0, 0.0, 0.0, 0.0, -1.0, 0.0, 0.0, 0.0, 0.0, -1.0, 0.0];
        var10[5] = h3d.Matrix.L(var342);
        this.cubeDir = cast hl.types.ArrayObj.alloc(var10);
        super(new h3d.shader.Blur(), null);
        this.set_radius(radius);
        this.set_quality(quality);
        this.set_gain(gain);
        this.set_linear(linear);
    }

    public function set_radius(r: Float): Float {
        if (this.radius == r) {
            return r;
        }
        this.values = null;
        this.radius = r;
        return r;
    }

    public function set_quality(q: Float): Float {
        if (this.quality == q) {
            return q;
        }
        this.values = null;
        this.quality = q;
        return q;
    }

    public function set_gain(s: Float): Float {
        if (this.gain == s) {
            return s;
        }
        this.values = null;
        this.gain = s;
        return s;
    }

    public function set_linear(b: Float): Float {
        if (this.linear == b) {
            return b;
        }
        this.values = null;
        this.linear = b;
        return b;
    }

    public function gauss(x: Float, s: Float): Float {
        if (s <= 0.0) {
            return (x == 0.0 ? 1.0 : 0.0);
        }
        var sq: Float = s * s;
        var p: Float = Math.pow(2.718281828459, -(x * x) / (2.0 * sq));
        return p / Math.sqrt(2.0 * Math.PI * sq);
    }

    public function calcValues(): Void {
        var var9: Float;
        var width: Int;
        var i1: Int;
        var i2: Int;
        var g1: Float;
        var g2: Float;
        var g: Float;
        var offsets2: Array<Float>;
        var var20: Float;
        var var70: Float;
        var var107: Float;
        var var125: Float;
        var var140: Float;
        var offsets3: Array<Float>;
        var linear2: Float;
        var var27: Float;
        this.values = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.offsets = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        var tot: Float = 0.0;
        var quality2: Float = this.quality;
        if (quality2 < 0.0) {
            var9 = 0.0;
        } else {
            if (quality2 > 1.0) {
                var9 = 1.0;
            } else {
                var9 = quality2;
            }
        }
        var qadj: Float = var9 * 0.7 + 0.3;
        if (this.radius > 0.0) {
            var var41: Float = this.radius - 1.0;
            width = Math.ceil((var41 < 1.0 ? 1.0 : var41) * qadj / 2.0);
        } else {
            width = 0;
        }
        var sigma: Float = Math.sqrt(this.radius);
        var var14: Int = width + 1;
        for (i in 0...var14) {
            i1 = i * 2;
            i2 = (i == 0 ? 0 : i * 2 - 1);
            g1 = this.gauss(i1, sigma);
            g2 = this.gauss(i2, sigma);
            g = g1 + g2;
            this.values[i] = g;
            offsets2 = this.offsets;
            if (i == 0) {
                var20 = 0.0;
            } else {
                var20 = (g1 * i1 + g2 * i2) / (g * i * Math.sqrt(qadj));
            }
            offsets2[i] = var20;
            var70 = tot + g;
            tot = var70;
            if (i > 0) {
                tot = var70 + g;
            }
        }
        var var82: Float = this.values[0] * (0.01 / qadj);
        while (this.values.length > 2) {
            var last: Float = this.values[this.values.length - 1];
            if (var82 < last) {
                break;
            }
            tot -= last * 2.0;
            this.values.pop();
        }
        tot /= this.gain;
        var valuesLength: Int = this.values.length;
        for (i in 0...valuesLength) {
            var107 = this.values[i];
            this.values[i] = this.values[i] / tot;
        }
        if (this.linear > 0.0) {
            var var119: Float = this.gain / (this.values.length * 2 - 1);
            var valuesLength2: Int = this.values.length;
            for (i in 0...valuesLength2) {
                var125 = this.values[i];
                this.values[i] = var125 + this.linear * (var119 - var125);
                var140 = this.offsets[i];
                offsets3 = this.offsets;
                linear2 = this.linear;
                if (i == 0) {
                    var27 = 0.0;
                } else {
                    var27 = (i * 2 - 0.5) / (i * qadj);
                }
                offsets3[i] = var140 + linear2 * (var27 - var140);
            }
        }
    }

    public function apply(ctx: h3d.impl.RenderContext, src: h3d.mat.Texture, output: h3d.mat.Texture): Void {
        var var24: Array<h3d.mat.TextureFlags>;
        if (this.radius <= 0.0 && (cast this.shader : h3d.shader.Blur).fixedColor__ == null) {
            if (output != null) {
                h3d.pass.Copy.run(src, output, null, null);
            }
            return;
        }
        if (output == null) {
            output = src;
        }
        if (this.values == null) {
            this.calcValues();
        }
        var isCube: Bool = src.flags & 2 != 0;
        var faceCount: Int = (isCube ? 6 : 1);
        var ctxTextures: h3d.impl.TextureCache = ctx.textures;
        var srcWidth: Int = src.width;
        var srcHeight: Int = src.height;
        var srcFormat: hxd.PixelFormat = src.format;
        if (isCube) {
            var24 = [h3d.mat.TextureFlags.Target, h3d.mat.TextureFlags.Cube];
        } else {
            var24 = [h3d.mat.TextureFlags.Target];
        }
        var tmp: h3d.mat.Texture = ctxTextures.allocTarget(null, srcWidth, srcHeight, false, srcFormat, var24);
        var shader2: h3d.shader.Blur = (cast this.shader : h3d.shader.Blur);
        shader2.constModified = true;
        shader2.Quality__ = this.values.length;
        (cast this.shader : h3d.shader.Blur).values__ = this.values;
        (cast this.shader : h3d.shader.Blur).offsets__ = this.offsets;
        if (isCube) {
            (cast this.shader : h3d.shader.Blur).cubeTexture__ = src;
            var shader3: h3d.shader.Blur = (cast this.shader : h3d.shader.Blur);
            shader3.constModified = true;
            shader3.isCube__ = true;
        } else {
            (cast this.shader : h3d.shader.Blur).texture__ = src;
            var shader4: h3d.shader.Blur = (cast this.shader : h3d.shader.Blur);
            shader4.constModified = true;
            shader4.isCube__ = false;
        }
        var pixel__2: h3d.Vector = (cast this.shader : h3d.shader.Blur).pixel__;
        pixel__2.x = 1.0 / src.width;
        pixel__2.y = 0.0;
        pixel__2.z = 0.0;
        pixel__2.w = 1.0;
        for (i in 0...faceCount) {
            super.get_engine().pushTarget(tmp, i);
            if (isCube) {
                (cast this.shader : h3d.shader.Blur).cubeDir__ = this.cubeDir[i];
            }
            super.render();
            super.get_engine().popTarget();
        }
        if (isCube) {
            (cast this.shader : h3d.shader.Blur).cubeTexture__ = tmp;
        } else {
            (cast this.shader : h3d.shader.Blur).texture__ = tmp;
        }
        var pixel__3: h3d.Vector = (cast this.shader : h3d.shader.Blur).pixel__;
        pixel__3.x = 0.0;
        pixel__3.y = 1.0 / src.height;
        pixel__3.z = 0.0;
        pixel__3.w = 1.0;
        var outDepth: h3d.mat.DepthBuffer = output.depthBuffer;
        output.depthBuffer = null;
        for (i in 0...faceCount) {
            super.get_engine().pushTarget(output, i);
            if (isCube) {
                (cast this.shader : h3d.shader.Blur).cubeDir__ = this.cubeDir[i];
            }
            super.render();
            super.get_engine().popTarget();
        }
        output.depthBuffer = outDepth;
    }
}
