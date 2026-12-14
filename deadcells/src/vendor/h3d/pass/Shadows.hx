package h3d.pass;

class Shadows extends h3d.pass.Default {
    public var lightCamera: h3d.Camera;
    public var format: hxd.PixelFormat;
    public var staticTexture: h3d.mat.Texture;
    public var light: h3d.scene.Light;
    public var mode: h3d.pass.RenderMode;
    public var size: Int;
    public var shader: hxsl.Shader;
    public var blur: h3d.pass.Blur;
    public var power: Float;
    public var bias: Float;

    public function new(light_: h3d.scene.Light) {
        this.bias = 0.01;
        this.power = 30.0;
        this.size = 1024;
        this.mode = h3d.pass.RenderMode.None;
        if (this.format == null) {
            this.format = hxd.PixelFormat.R16F;
        }
        var driverIsSupportedFormat: Bool = h3d.Engine.CURRENT.driver.isSupportedFormat(this.format);
        if (!driverIsSupportedFormat) {
            this.format = h3d.mat.Texture.nativeFormat;
        }
        super("shadows");
        this.light = light_;
        this.blur = new h3d.pass.Blur(cast 5);
        this.blur.set_quality(0.5);
        var blurShader: h3d.shader.Blur = (cast this.blur.shader : h3d.shader.Blur);
        blurShader.constModified = true;
        blurShader.isDepth__ = this.format == h3d.mat.Texture.nativeFormat;
    }

    public function set_size(s: Int): Int {
        if (s != this.size && this.staticTexture != null) {
            this.staticTexture.dispose();
            this.staticTexture = null;
        }
        this.size = s;
        return s;
    }

    public function getShadowProj(): h3d.Matrix {
        return this.lightCamera.m;
    }

    public function isUsingWorldDist(): Bool {
        return false;
    }

    public override function getOutputs(): Array<hxsl.Output> {
        if (this.isUsingWorldDist()) {
            var var3: hl.NativeArray<hxsl.Output> = new hl.NativeArray<hxsl.Output>(1);
            var var6: hxsl.Output = hxsl.Output.Value("output.worldDist", 1);
            var var2: Array<hxsl.Component> = [hxsl.Component.X, hxsl.Component.X, hxsl.Component.X, hxsl.Component.X];
            var3[0] = hxsl.Output.Swiz(var6, var2);
            return cast hl.types.ArrayObj.alloc(var3);
        }
        if (this.format == h3d.mat.Texture.nativeFormat) {
            var var29: hl.NativeArray<hxsl.Output> = new hl.NativeArray<hxsl.Output>(1);
            var var32: hxsl.Output = hxsl.Output.Value("output.depth", null);
            var29[0] = hxsl.Output.PackFloat(var32);
            return cast hl.types.ArrayObj.alloc(var29);
        }
        var var38: hl.NativeArray<hxsl.Output> = new hl.NativeArray<hxsl.Output>(1);
        var var42: hxsl.Output = hxsl.Output.Value("output.depth", 1);
        var var54: Array<hxsl.Component> = [hxsl.Component.X, hxsl.Component.X, hxsl.Component.X, hxsl.Component.X];
        var38[0] = hxsl.Output.Swiz(var42, var54);
        return cast hl.types.ArrayObj.alloc(var38);
    }

    public function filterPasses(passes: h3d.pass.Object): h3d.pass.Object {
        var head: h3d.pass.Object;
        var prev: h3d.pass.Object;
        var last: h3d.pass.Object;
        var cur: h3d.pass.Object;
        var var5: Bool = false;
        var isStatic: Bool;
        var var2: Int = Type.enumIndex(this.mode);
        switch (var2) {
            case 0:
                return null;
            case 1:
                if (!this.ctx.computingStatic) {
                    return null;
                }
                isStatic = true;
                head = null;
                prev = null;
                last = null;
                cur = passes;
                while (cur != null) {
                    if (cur.pass.isStatic == isStatic) {
                        if (head == null) {
                            prev = cur;
                            head = cur;
                        } else {
                            prev.next = cur;
                            prev = cur;
                        }
                    } else {
                        if (last == null) {
                            last = cur;
                        } else {
                            last.next = cur;
                            last = cur;
                        }
                    }
                    cur = cur.next;
                }
                if (last != null) {
                    last.next = head;
                }
                if (prev != null) {
                    prev.next = null;
                }
                return head;
            case 2:
                return (this.ctx.computingStatic ? null : passes);
            case 3:
                isStatic = this.ctx.computingStatic;
                head = null;
                prev = null;
                last = null;
                cur = passes;
                while (cur != null) {
                    if (cur.pass.isStatic == isStatic) {
                        if (head == null) {
                            prev = cur;
                            head = cur;
                        } else {
                            prev.next = cur;
                            prev = cur;
                        }
                    } else {
                        if (last == null) {
                            last = cur;
                        } else {
                            last.next = cur;
                            last = cur;
                        }
                    }
                    cur = cur.next;
                }
                if (last != null) {
                    last.next = head;
                }
                if (prev != null) {
                    prev.next = null;
                }
                return head;
            default:
                head = null;
                prev = null;
                last = null;
                cur = passes;
                while (cur != null) {
                    if (cur.pass.isStatic == var5) {
                        if (head == null) {
                            prev = cur;
                            head = cur;
                        } else {
                            prev.next = cur;
                            prev = cur;
                        }
                    } else {
                        if (last == null) {
                            last = cur;
                        } else {
                            last.next = cur;
                            last = cur;
                        }
                    }
                    cur = cur.next;
                }
                if (last != null) {
                    last.next = head;
                }
                if (prev != null) {
                    prev.next = null;
                }
                return head;
        }
    }
}
