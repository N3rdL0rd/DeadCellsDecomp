package h3d;

class Engine {
    public static var CURRENT: h3d.Engine = null;

    public var driver: h3d.impl.Driver;
    public var mem: h3d.impl.ManagedBuffer.MemoryManager;
    public var hardware: Bool;
    public var width: Int;
    public var height: Int;
    public var debug: Bool;
    public var drawTriangles: Int;
    public var drawCalls: Int;
    public var shaderSwitches: Int;
    public var backgroundColor: Null<Int>;
    public var autoResize: Bool;
    public var fullScreen: Bool;
    public var realFps: Float;
    public var lastTime: Float;
    public var antiAlias: Int;
    public var tmpVector: h3d.Vector;
    public var window: hxd.Window;
    public var targetTmp: TargetTmp;
    public var targetStack: TargetTmp;
    public var currentTargetTex: h3d.mat.Texture;
    public var currentTargetLayer: Int;
    public var currentTargetMip: Int;
    public var needFlushTarget: Bool;
    public var nullTexture: h3d.mat.Texture;
    public var textureColorCache: haxe.ds.IntMap<h3d.mat.Texture>;
    public var ready: Bool;
    public var resCache: haxe.ds.ObjectMap<Dynamic,Dynamic>;

    public function new(hardware: Bool = true, aa: Int = 0) {
        this.resCache = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        this.ready = false;
        this.textureColorCache = new haxe.ds.IntMap<h3d.mat.Texture>();
        this.tmpVector = new h3d.Vector();
        this.backgroundColor = -16777216;
        this.hardware = hardware;
        this.antiAlias = aa;
        this.autoResize = true;
        this.set_fullScreen(!hxd.System.getValue(hxd.SystemValue.IsWindowed));
        this.window = hxd.Window.getInstance();
        this.realFps = hxd.System.getDefaultFrameRate();
        this.lastTime = Sys.time();
        this.window.addResizeEvent(this.onWindowResize);
        this.driver = new h3d.impl.GlDriver(this.antiAlias);
        h3d.Engine.CURRENT = this;
    }

    public function init(): Void {
        this.driver.init(this.onCreate, !this.hardware);
    }

    public function selectShader(shader_: hxsl.RuntimeShader): Void {
        if (this.needFlushTarget) {
            this.doFlushTarget();
        }
        if (this.driver.selectShader(shader_)) {
            this.shaderSwitches++;
        }
    }

    public function selectMaterial(pass: hxd.impl.Serializable.Pass): Void {
        this.driver.selectMaterial(pass);
    }

    public function uploadShaderBuffers(buffers: h3d.shader.Buffers, which: Int): Void {
        this.driver.uploadShaderBuffers(buffers, which);
    }

    public function selectBuffer(buf: h3d.Buffer): Bool {
        if (buf.isDisposed()) {
            return false;
        }
        if (this.needFlushTarget) {
            this.doFlushTarget();
        }
        this.driver.selectBuffer(buf);
        return true;
    }

    public function renderBuffer(b: h3d.Buffer, indexes: h3d.Indexes, vertPerTri: Int, startTri: Int = 0, drawTri: Int = -1): Void {
        var bNext: h3d.Buffer;
        if (indexes.isDisposed()) {
            return;
        }
        while (true) {
            var bVertices: Int = b.vertices;
            var ntri: Int = Std.int(b.vertices / vertPerTri);
            var bPosition: Int = b.position;
            var pos: Int = Std.int(b.position / vertPerTri);
            if (startTri > 0) {
                if (startTri >= ntri) {
                    startTri -= ntri;
                    bNext = b.next;
                    b = b.next;
                    if (b == null) {
                        break;
                    }
                    continue;
                }
                pos += startTri;
                ntri -= startTri;
                startTri = 0;
            }
            if (drawTri >= 0) {
                if (drawTri == 0) {
                    return;
                }
                var var29: Int = drawTri - ntri;
                drawTri = var29;
                if (var29 < 0) {
                    ntri += drawTri;
                    drawTri = 0;
                }
            }
            if (ntri > 0 && this.selectBuffer(b)) {
                this.driver.draw(indexes.ibuf, pos * 3, ntri);
                this.drawTriangles += ntri;
                this.drawCalls++;
            }
            var bNext2: h3d.Buffer = b.next;
            b = b.next;
            if (b == null) {
                break;
            }
        }
    }

    public function renderIndexed(b: h3d.Buffer, indexes: h3d.Indexes, startTri: Int = 0, drawTri: Int = -1): Void {
        if (b.next != null) {
            throw "Buffer is split";
        }
        if (indexes.isDisposed()) {
            return;
        }
        var maxTri: Int = Std.int(indexes.count / 3.0);
        if (drawTri < 0) {
            drawTri = maxTri - startTri;
        }
        if (drawTri > 0 && this.selectBuffer(b)) {
            this.driver.draw(indexes.ibuf, startTri * 3, drawTri);
            this.drawTriangles += drawTri;
            this.drawCalls++;
        }
    }

    public function set_debug(d: Bool): Bool {
        this.debug = d;
        this.driver.setDebug(this.debug);
        return d;
    }

    public function onCreate(disposed: Bool): Void {
        h3d.Engine.CURRENT = this;
        if (this.autoResize) {
            this.width = this.window.get_width();
            this.height = this.window.get_height();
        }
        if (disposed) {
            this.mem.onContextLost();
        } else {
            this.mem = new h3d.impl.ManagedBuffer.MemoryManager(this.driver);
            this.mem.init();
        }
        this.hardware = this.driver.hasFeature(h3d.impl.Feature.HardwareAccelerated);
        this.set_debug(this.debug);
        this.set_fullScreen(this.fullScreen);
        this.resize(this.width, this.height);
        if (disposed) {
            this.onContextLost();
        } else {
            this.onReady();
        }
        this.ready = true;
    }

    public function onWindowResize(): Void {
        if (this.autoResize && !this.driver.isDisposed()) {
            var w: Int = this.window.get_width();
            var h: Int = this.window.get_height();
            if (w != this.width || h != this.height) {
                this.resize(w, h);
            }
            this.onResized();
        }
    }

    public function set_fullScreen(v: Bool): Bool {
        this.fullScreen = v;
        if (this.mem != null && hxd.System.getValue(hxd.SystemValue.IsWindowed)) {
            this.window.setFullScreen(v);
        }
        return v;
    }

    public function resize(width: Int, height: Int): Void {
        if (width < 32) {
            width = 32;
        }
        if (height < 32) {
            height = 32;
        }
        this.width = width;
        this.height = height;
        if (!this.driver.isDisposed()) {
            this.driver.resize(width, height);
        }
    }

    public function begin(): Bool {
        if (this.driver.isDisposed()) {
            return false;
        }
        this.drawTriangles = 0;
        this.shaderSwitches = 0;
        this.drawCalls = 0;
        this.targetStack = null;
        this.needFlushTarget = this.currentTargetTex != null;
        this.driver.begin(hxd.Timer.frameCount);
        if (this.backgroundColor != null) {
            this.clear(this.backgroundColor, cast 1, 0);
        }
        return true;
    }

    public function end(): Void {
        this.driver.end();
    }

    public function getCurrentTarget(): h3d.mat.Texture {
        if (this.targetStack == null) {
            return null;
        }
        return this.targetStack.t;
    }

    public function pushTarget(tex: h3d.mat.Texture, layer: Int = 0, mipLevel: Int = 0): Void {
        var c: TargetTmp = this.targetTmp;
        if (c == null) {
            c = new TargetTmp(tex, this.targetStack, layer, mipLevel);
        } else {
            this.targetTmp = c.next;
            c.t = tex;
            c.next = this.targetStack;
            c.mipLevel = mipLevel;
            c.layer = layer;
        }
        this.targetStack = c;
        this.updateNeedFlush();
    }

    public function updateNeedFlush(): Void {
        var t: TargetTmp = this.targetStack;
        if (t == null) {
            this.needFlushTarget = this.currentTargetTex != null;
        } else {
            this.needFlushTarget = this.currentTargetTex != t.t || this.currentTargetLayer != t.layer || this.currentTargetMip != t.mipLevel;
        }
    }

    public function pushTargets(textures: Array<h3d.mat.Texture>): Void {
        if (this.nullTexture == null) {
            this.nullTexture = new h3d.mat.Texture(0, 0, [h3d.mat.TextureFlags.NoAlloc], null, null);
        }
        this.pushTarget(this.nullTexture);
        this.driver.setRenderTargets(textures);
        this.currentTargetTex = this.nullTexture;
        this.needFlushTarget = false;
    }

    public function popTarget(): Void {
        var c: TargetTmp = this.targetStack;
        if (c == null) {
            throw "popTarget() with no matching pushTarget()";
        }
        this.targetStack = c.next;
        this.updateNeedFlush();
        c.t = null;
        c.next = this.targetTmp;
        this.targetTmp = c;
    }

    public function doFlushTarget(): Void {
        var t: TargetTmp = this.targetStack;
        if (t == null) {
            this.driver.setRenderTarget(null);
            this.currentTargetTex = null;
        } else {
            this.driver.setRenderTarget(t.t, t.layer, t.mipLevel);
            this.currentTargetTex = t.t;
            this.currentTargetLayer = t.layer;
            this.currentTargetMip = t.mipLevel;
        }
        this.needFlushTarget = false;
    }

    public function clear(color: Null<Int>, depth: Null<Float>, stencil: Null<Int>): Void {
        var var33: h3d.Vector;
        if (color != null) {
            var tmpVector2: h3d.Vector = this.tmpVector;
            var var6: Int = cast(color, Int);
            tmpVector2.x = (var6 >> 16 & 255) / 255.0;
            tmpVector2.y = (var6 >> 8 & 255) / 255.0;
            tmpVector2.z = (var6 & 255) / 255.0;
            tmpVector2.w = (var6 >>> 24) / 255.0;
        }
        if (this.needFlushTarget) {
            this.doFlushTarget();
        }
        var driver2: h3d.impl.Driver = this.driver;
        if (color == null) {
            var33 = null;
        } else {
            var33 = this.tmpVector;
        }
        driver2.clear(var33, depth, stencil);
    }

    public function setRenderZone(x: Int = 0, y: Int = 0, width: Int = -1, height: Int = -1): Void {
        if (this.needFlushTarget) {
            this.doFlushTarget();
        }
        this.driver.setRenderZone(x, y, width, height);
    }

    public function render(obj: { function render(a0: h3d.Engine): Void; }): Bool {
        if (!this.begin()) {
            return false;
        }
        obj.render(this);
        this.end();
        var delta: Float = Sys.time() - this.lastTime;
        this.lastTime += delta;
        if (delta > 0.0) {
            var curFps: Float = 1.0 / delta;
            if (this.realFps * 2.0 < curFps) {
                curFps = this.realFps * 2.0;
            } else {
                if (curFps < this.realFps * 0.5) {
                    curFps = this.realFps * 0.5;
                }
            }
            var f: Float = delta / 0.5;
            if (f > 0.3) {
                f = 0.3;
            }
            this.realFps = this.realFps * (1.0 - f) + curFps * f;
        }
        return true;
    }

    public dynamic function onResized(): Void {
    }

    public dynamic function onReady(): Void {
    }

    public dynamic function onContextLost(): Void {
    }
}

private class TargetTmp {
    public var t: h3d.mat.Texture;
    public var next: TargetTmp;
    public var layer: Int;
    public var mipLevel: Int;

    public function new(t: h3d.mat.Texture, n: TargetTmp, l: Int, m: Int) {
        this.t = t;
        this.next = n;
        this.layer = l;
        this.mipLevel = m;
    }
}
