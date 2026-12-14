package h2d;

class RenderContext extends h3d.impl.RenderContext {
    public var globalAlpha: Float;
    public var bufPos: Int;
    public var scene: h2d.Scene;
    public var defaultSmooth: Bool;
    public var killAlpha: Bool;
    public var front2back: Bool;
    public var onBeginDraw: ((h2d.Drawable) -> Bool);
    public var onEnterFilter: ((h2d.Object<Dynamic>) -> Bool);
    public var onLeaveFilter: ((h2d.Object<Dynamic>) -> Void);
    public var tmpBounds: h2d.col.Bounds;
    public var texture: h3d.mat.Texture;
    public var baseShader: h3d.shader.Base2d;
    public var manager: h3d.pass.ShaderManager;
    public var compiledShader: hxsl.RuntimeShader;
    public var buffers: h3d.shader.Buffers;
    public var fixedBuffer: h3d.Buffer;
    public var pass: hxd.impl.Serializable.Pass;
    public var currentShaders: hxsl.ShaderList;
    public var baseShaderList: hxsl.ShaderList;
    public var currentObj: h2d.Drawable;
    public var stride: Int;
    public var targetsStack: Array<{ var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; }>;
    public var targetsStackIndex: Int;
    public var filterStack: Array<h2d.Object<Dynamic>>;
    public var inFilter: h2d.Object<Dynamic>;
    public var inFilterBlend: h2d.BlendMode;
    public var curX: Int;
    public var curY: Int;
    public var curWidth: Int;
    public var curHeight: Int;
    public var hasRenderZone: Bool;
    public var renderX: Float;
    public var renderY: Float;
    public var renderW: Float;
    public var renderH: Float;
    public var currentBlend: h2d.BlendMode;
    public var baseFlipY: Float;
    public var targetFlipY: Float;

    public function new(scene: h2d.Scene) {
        this.tmpBounds = new h2d.col.Bounds();
        this.defaultSmooth = false;
        this.globalAlpha = 1.0;
        super();
        this.scene = scene;
        this.bufPos = 0;
        this.manager = new h3d.pass.ShaderManager(null);
        this.pass = new hxd.impl.Serializable.Pass("", null, null);
        this.pass.depth(true, h3d.mat.Compare.Always);
        this.pass.set_culling(h3d.mat.Face.None);
        this.baseShader = new h3d.shader.Base2d();
        this.baseShader.setPriority(100);
        this.baseShader.zValue__ = 0.0;
        this.baseShaderList = new hxsl.ShaderList(this.baseShader, null);
        this.targetsStack = ([] : Array<{ var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; }>);
        this.targetsStackIndex = 0;
        this.filterStack = ([] : Array<h2d.Object<Dynamic>>);
    }

    public function dispose(): Void {
        this.textures.dispose();
        if (this.fixedBuffer != null) {
            this.fixedBuffer.dispose();
        }
    }

    public function begin(): Void {
        var var28: Float;
        this.texture = null;
        this.currentObj = null;
        this.bufPos = 0;
        this.stride = 0;
        this.curX = 0;
        this.curY = 0;
        this.targetFlipY = (this.engine.driver.hasFeature(h3d.impl.Feature.BottomLeftCoords) ? -1.0 : 1.0);
        if (this.engine.getCurrentTarget() != null) {
            var28 = this.targetFlipY;
        } else {
            var28 = 1.0;
        }
        this.baseFlipY = var28;
        this.inFilter = null;
        this.curWidth = this.scene.width;
        this.curHeight = this.scene.height;
        this.manager.globals.set("time", this.time);
        var baseShader2: h3d.shader.Base2d = this.baseShader;
        baseShader2.constModified = true;
        baseShader2.pixelAlign__ = false;
        var baseShaderHalfPixelInverse__: h3d.Vector = this.baseShader.halfPixelInverse__;
        baseShaderHalfPixelInverse__.x = 0.5 / this.engine.width;
        baseShaderHalfPixelInverse__.y = 0.5 / this.engine.height;
        baseShaderHalfPixelInverse__.z = 0.0;
        baseShaderHalfPixelInverse__.w = 1.0;
        var baseShaderViewport__: h3d.Vector = this.baseShader.viewport__;
        baseShaderViewport__.x = -this.scene.width * 0.5;
        baseShaderViewport__.y = -this.scene.height * 0.5;
        baseShaderViewport__.z = 2.0 / this.scene.width;
        baseShaderViewport__.w = -2.0 * this.baseFlipY / this.scene.height;
        var baseShaderFilterMatrixA__: h3d.Vector = this.baseShader.filterMatrixA__;
        baseShaderFilterMatrixA__.x = 1.0;
        baseShaderFilterMatrixA__.y = 0.0;
        baseShaderFilterMatrixA__.z = 0.0;
        baseShaderFilterMatrixA__.w = 1.0;
        var baseShaderFilterMatrixB__: h3d.Vector = this.baseShader.filterMatrixB__;
        baseShaderFilterMatrixB__.x = 0.0;
        baseShaderFilterMatrixB__.y = 1.0;
        baseShaderFilterMatrixB__.z = 0.0;
        baseShaderFilterMatrixB__.w = 1.0;
        this.baseShaderList.next = null;
        this.initShaders(this.baseShaderList);
        this.engine.selectMaterial(this.pass);
        this.textures.begin();
    }

    public function initShaders(shaders: hxsl.ShaderList): Void {
        this.currentShaders = shaders;
        this.compiledShader = this.manager.compileShaders(shaders);
        if (this.buffers == null) {
            this.buffers = new h3d.shader.Buffers(this.compiledShader);
        } else {
            var buffers2: h3d.shader.Buffers = this.buffers;
            var compiledShader2: hxsl.RuntimeShader = this.compiledShader;
            buffers2.vertex.grow(compiledShader2.vertex);
            buffers2.fragment.grow(compiledShader2.fragment);
        }
        this.manager.fillGlobals(this.buffers, this.compiledShader);
        this.engine.selectShader(this.compiledShader);
        this.engine.uploadShaderBuffers(this.buffers, 0);
    }

    public function end(): Void {
        this.texture = null;
        this.currentObj = null;
        this.baseShaderList.next = null;
        if (this.targetsStackIndex != 0) {
            throw "Missing popTarget()";
        }
    }

    public function pushFilter(spr: h2d.Object<Dynamic>): Bool {
        if (this.filterStack.length == 0 && this.onEnterFilter != null && !this.onEnterFilter(spr)) {
            return false;
        }
        this.filterStack.push(spr);
        this.inFilter = spr;
        return true;
    }

    public function popFilter(): Void {
        var spr: h2d.Object<Dynamic> = this.filterStack.pop();
        if (this.filterStack.length > 0) {
            this.inFilter = this.filterStack[this.filterStack.length - 1];
        } else {
            this.inFilter = null;
            if (this.onLeaveFilter != null) {
                this.onLeaveFilter(spr);
            }
        }
    }

    public function pushTarget(t: h3d.mat.Texture, startX: Int = 0, startY: Int = 0, width: Int = -1, height: Int = -1): Void {
        var var13: Int;
        var var28: Int;
        var var30: Int;
        var var34: Int;
        this.engine.pushTarget(t);
        this.initShaders(this.baseShaderList);
        if (width < 0) {
            if (t == null) {
                var13 = this.scene.width;
            } else {
                var13 = t.width;
            }
            width = var13;
        }
        if (height < 0) {
            if (t == null) {
                var28 = this.scene.height;
            } else {
                var28 = t.height;
            }
            height = var28;
        }
        var baseShaderHalfPixelInverse__: h3d.Vector = this.baseShader.halfPixelInverse__;
        if (t == null) {
            var30 = this.engine.width;
        } else {
            var30 = t.width;
        }
        baseShaderHalfPixelInverse__.x = 0.5 / var30;
        if (t == null) {
            var34 = this.engine.height;
        } else {
            var34 = t.height;
        }
        baseShaderHalfPixelInverse__.y = 0.5 / var34;
        baseShaderHalfPixelInverse__.z = 0.0;
        baseShaderHalfPixelInverse__.w = 1.0;
        var baseShaderViewport__: h3d.Vector = this.baseShader.viewport__;
        baseShaderViewport__.x = -width * 0.5 - startX;
        baseShaderViewport__.y = -height * 0.5 - startY;
        baseShaderViewport__.z = 2.0 / width;
        baseShaderViewport__.w = -2.0 * this.targetFlipY / height;
        this.targetsStackIndex++;
        if (this.targetsStack.length < this.targetsStackIndex) {
            this.targetsStack.push(cast { t: t, x: startX, y: startY, w: width, h: height, hasRZ: this.hasRenderZone, rzX: this.renderX, rzY: this.renderY, rzW: this.renderW, rzH: this.renderH });
        } else {
            var o: { var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; } = this.targetsStack[this.targetsStackIndex - 1];
            o.t = t;
            o.x = startX;
            o.y = startY;
            o.w = width;
            o.h = height;
            o.hasRZ = this.hasRenderZone;
            o.rzX = this.renderX;
            o.rzY = this.renderY;
            o.rzW = this.renderW;
            o.rzH = this.renderH;
        }
        this.curX = startX;
        this.curY = startY;
        this.curWidth = width;
        this.curHeight = height;
        this.currentBlend = null;
        if (this.hasRenderZone) {
            this.hasRenderZone = false;
            this.engine.setRenderZone();
        }
    }

    public function popTarget(restore: Bool = true): Void {
        var t: h3d.mat.Texture;
        var startX: Int;
        var startY: Int;
        var width: Int;
        var height: Int;
        var var22: Int;
        var var41: Int;
        var var64: Float;
        if (this.targetsStackIndex <= 0) {
            throw "Too many popTarget()";
        }
        var targetsStack2: Array<{ var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; }> = cast this.targetsStack;
        var var27: Int = this.targetsStackIndex - 1;
        this.targetsStackIndex = var27;
        var pinf: { var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; } = targetsStack2[var27];
        this.engine.popTarget();
        if (restore) {
            var tinf: { var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; } = this.targetsStack[this.targetsStackIndex - 1];
            if (tinf == null) {
                t = null;
            } else {
                t = tinf.t;
            }
            if (tinf == null) {
                startX = 0;
            } else {
                startX = tinf.x;
            }
            if (tinf == null) {
                startY = 0;
            } else {
                startY = tinf.y;
            }
            if (tinf == null) {
                width = this.scene.width;
            } else {
                width = tinf.w;
            }
            if (tinf == null) {
                height = this.scene.height;
            } else {
                height = tinf.h;
            }
            this.initShaders(this.baseShaderList);
            var baseShaderHalfPixelInverse__: h3d.Vector = this.baseShader.halfPixelInverse__;
            if (t == null) {
                var22 = this.engine.width;
            } else {
                var22 = t.width;
            }
            baseShaderHalfPixelInverse__.x = 0.5 / var22;
            if (t == null) {
                var41 = this.engine.height;
            } else {
                var41 = t.height;
            }
            baseShaderHalfPixelInverse__.y = 0.5 / var41;
            baseShaderHalfPixelInverse__.z = 0.0;
            baseShaderHalfPixelInverse__.w = 1.0;
            var baseShaderViewport__: h3d.Vector = this.baseShader.viewport__;
            baseShaderViewport__.x = -width * 0.5 - startX;
            baseShaderViewport__.y = -height * 0.5 - startY;
            baseShaderViewport__.z = 2.0 / width;
            if (t == null) {
                var64 = this.baseFlipY;
            } else {
                var64 = this.targetFlipY;
            }
            baseShaderViewport__.w = -2.0 * var64 / height;
            this.curX = startX;
            this.curY = startY;
            this.curWidth = width;
            this.curHeight = height;
        }
        if (pinf.hasRZ) {
            this.setRenderZone(pinf.rzX, pinf.rzY, pinf.rzW, pinf.rzH);
        }
    }

    public function setRenderZone(x: Float, y: Float, w: Float, h: Float): Void {
        this.hasRenderZone = true;
        this.renderX = x;
        this.renderY = y;
        this.renderW = w;
        this.renderH = h;
        var scaleX: Float = this.engine.width / this.scene.width;
        var scaleY: Float = this.engine.height / this.scene.height;
        if (this.inFilter != null) {
            var fa: h3d.Vector = this.baseShader.filterMatrixA__;
            var fb: h3d.Vector = this.baseShader.filterMatrixB__;
            var x2: Float = x + w;
            var y2: Float = y + h;
            var rx1: Float = x * fa.x + y * fa.y + fa.z;
            var ry1: Float = x * fb.x + y * fb.y + fb.z;
            var rx2: Float = x2 * fa.x + y2 * fa.y + fa.z;
            var ry2: Float = x2 * fb.x + y2 * fb.y + fb.z;
            x = rx1;
            y = ry1;
            w = rx2 - rx1;
            h = ry2 - ry1;
        }
        this.engine.setRenderZone(Std.int((x - this.curX) * scaleX + 1e-10), Std.int((y - this.curY) * scaleY + 1e-10), Std.int(w * scaleX + 1e-10), Std.int(h * scaleY + 1e-10));
    }

    public function drawScene(): Void {
        this.scene.drawRec(this);
    }

    public function beforeDraw(): Void {
        var var8: Bool;
        var var7: h3d.mat.Filter;
        var var11: h3d.mat.Wrap;
        if (this.texture == null) {
            this.texture = h3d.mat.Texture.fromColor(16711935, null, null);
        }
        this.baseShader.texture__ = this.texture;
        var texture2: h3d.mat.Texture = this.texture;
        if (this.currentObj.smooth == null) {
            var8 = this.defaultSmooth;
        } else {
            var8 = cast(this.currentObj.smooth, Bool);
        }
        if (var8) {
            var7 = h3d.mat.Filter.Linear;
        } else {
            var7 = h3d.mat.Filter.Nearest;
        }
        texture2.set_filter(var7);
        var texture3: h3d.mat.Texture = this.texture;
        if (this.currentObj.tileWrap && (this.currentObj.filter == null || this.inFilter != null)) {
            var11 = h3d.mat.Wrap.Repeat;
        } else {
            var11 = h3d.mat.Wrap.Clamp;
        }
        texture3.set_wrap(var11);
        var blend: h2d.BlendMode = this.currentObj.blendMode;
        if (this.inFilter == this.currentObj && blend == h2d.BlendMode.Erase) {
            blend = h2d.BlendMode.Add;
        }
        if (this.inFilterBlend != null) {
            blend = this.inFilterBlend;
        }
        if (blend != this.currentBlend) {
            this.currentBlend = blend;
            this.pass.setBlendMode(blend);
            if (blend == h2d.BlendMode.Alpha || blend == h2d.BlendMode.Add) {
                this.pass.set_blendAlphaSrc(h3d.mat.Blend.One);
                if (this.inFilterBlend != null) {
                    this.pass.set_blendSrc(h3d.mat.Blend.One);
                }
            }
        }
        this.manager.fillParams(this.buffers, this.compiledShader, this.currentShaders);
        this.engine.selectMaterial(this.pass);
        this.engine.uploadShaderBuffers(this.buffers, 1);
        this.engine.uploadShaderBuffers(this.buffers, 2);
        this.engine.uploadShaderBuffers(this.buffers, 3);
    }

    public function beginDrawObject(obj: h2d.Drawable, texture: h3d.mat.Texture): Bool {
        if (!this.beginDraw(obj, texture, true)) {
            return false;
        }
        if (this.inFilter == obj) {
            var baseShaderColor__: h3d.Vector = this.baseShader.color__;
            baseShaderColor__.x = 1.0;
            baseShaderColor__.y = 1.0;
            baseShaderColor__.z = 1.0;
            baseShaderColor__.w = 1.0;
        } else {
            var baseShaderColor__2: h3d.Vector = this.baseShader.color__;
            baseShaderColor__2.x = obj.color.x;
            baseShaderColor__2.y = obj.color.y;
            baseShaderColor__2.z = obj.color.z;
            baseShaderColor__2.w = obj.color.w * this.globalAlpha;
        }
        var baseShaderAbsoluteMatrixA__: h3d.Vector = this.baseShader.absoluteMatrixA__;
        baseShaderAbsoluteMatrixA__.x = obj.matA;
        baseShaderAbsoluteMatrixA__.y = obj.matC;
        baseShaderAbsoluteMatrixA__.z = obj.absX;
        baseShaderAbsoluteMatrixA__.w = 1.0;
        var baseShaderAbsoluteMatrixB__: h3d.Vector = this.baseShader.absoluteMatrixB__;
        baseShaderAbsoluteMatrixB__.x = obj.matB;
        baseShaderAbsoluteMatrixB__.y = obj.matD;
        baseShaderAbsoluteMatrixB__.z = obj.absY;
        baseShaderAbsoluteMatrixB__.w = 1.0;
        this.beforeDraw();
        return true;
    }

    public function drawTile(obj: h2d.Drawable, tile: h2d.Tile): Bool {
        var matA: Float;
        var matB: Float;
        var matC: Float;
        var matD: Float;
        var absX: Float;
        var absY: Float;
        var var109: Int;
        var var112: Float;
        var cx: Float;
        var cy: Float;
        var var41: Single;
        if (this.inFilter != null) {
            var f1: h3d.Vector = this.baseShader.filterMatrixA__;
            var f2: h3d.Vector = this.baseShader.filterMatrixB__;
            matA = obj.matA * f1.x + obj.matB * f1.y;
            matB = obj.matA * f2.x + obj.matB * f2.y;
            matC = obj.matC * f1.x + obj.matD * f1.y;
            matD = obj.matC * f2.x + obj.matD * f2.y;
            absX = obj.absX * f1.x + obj.absY * f1.y + f1.z;
            absY = obj.absX * f2.x + obj.absY * f2.y + f2.z;
        } else {
            matA = obj.matA;
            matB = obj.matB;
            matC = obj.matC;
            matD = obj.matD;
            absX = obj.absX;
            absY = obj.absY;
        }
        if (matB == 0.0 && matC == 0.0) {
            var tx: Float = tile.dx + tile.width * 0.5;
            var ty: Float = tile.dy + tile.height * 0.5;
            var objMatA: Float = obj.matA;
            var var106: Float = (objMatA < 0.0 ? -objMatA : objMatA);
            var objMatD: Float = obj.matD;
            var var21: Float = (objMatD < 0.0 ? -objMatD : objMatD);
            if (tile.height < tile.width) {
                var109 = tile.width;
            } else {
                var109 = tile.height;
            }
            var var111: Float = var109 * 1.5;
            if (var106 < var21) {
                var112 = var21;
            } else {
                var112 = var106;
            }
            var tr: Float = var111 * var112;
            cx = absX + tx * matA - this.curX;
            cy = absY + ty * matD - this.curY;
            if (cx < -tr || cy < -tr || this.curWidth < cx - tr || this.curHeight < cy - tr) {
                return false;
            }
        } else {
            var xMin: Float = 1e+20;
            var yMin: Float = 1e+20;
            var xMax: Float = -1e+20;
            var yMax: Float = -1e+20;
            var hw: Float = tile.width * 0.5;
            var hh: Float = tile.height * 0.5;
            var var138: Float = tile.dx * matA + tile.dy * matC;
            var var145: Float = tile.dx * matB + tile.dy * matD;
            if (var138 < xMin) {
                xMin = var138;
            }
            if (xMax < var138) {
                xMax = var138;
            }
            if (var145 < yMin) {
                yMin = var145;
            }
            if (yMax < var145) {
                yMax = var145;
            }
            var tileWidth: Int = tile.width;
            var var151: Float = (tileWidth + tile.dx) * matA + tile.dy * matC;
            var var157: Float = (tileWidth + tile.dx) * matB + tile.dy * matD;
            if (var151 < xMin) {
                xMin = var151;
            }
            if (xMax < var151) {
                xMax = var151;
            }
            if (var157 < yMin) {
                yMin = var157;
            }
            if (yMax < var157) {
                yMax = var157;
            }
            var tileHeight2: Int = tile.height;
            var var164: Float = tile.dx * matA + (tileHeight2 + tile.dy) * matC;
            var var170: Float = tile.dx * matB + (tileHeight2 + tile.dy) * matD;
            if (var164 < xMin) {
                xMin = var164;
            }
            if (xMax < var164) {
                xMax = var164;
            }
            if (var170 < yMin) {
                yMin = var170;
            }
            if (yMax < var170) {
                yMax = var170;
            }
            var tileWidth2: Int = tile.width;
            var tileHeight: Int = tile.height;
            var var179: Float = (tileWidth2 + tile.dx) * matA + (tileHeight + tile.dy) * matC;
            var var188: Float = (tileWidth2 + tile.dx) * matB + (tileHeight + tile.dy) * matD;
            if (var179 < xMin) {
                xMin = var179;
            }
            if (xMax < var179) {
                xMax = var179;
            }
            if (var188 < yMin) {
                yMin = var188;
            }
            if (yMax < var188) {
                yMax = var188;
            }
            cx = absX - this.curX;
            cy = absY - this.curY;
            if (cx + xMax < 0.0 || cy + yMax < 0.0 || this.curWidth < cx + xMin || this.curHeight < cy + yMin) {
                return false;
            }
        }
        if (!this.beginDraw(obj, tile.innerTex, true, true)) {
            return false;
        }
        if (this.inFilter == obj) {
            var baseShaderColor__: h3d.Vector = this.baseShader.color__;
            baseShaderColor__.x = 1.0;
            baseShaderColor__.y = 1.0;
            baseShaderColor__.z = 1.0;
            baseShaderColor__.w = 1.0;
        } else {
            var baseShaderColor__2: h3d.Vector = this.baseShader.color__;
            baseShaderColor__2.x = obj.color.x;
            baseShaderColor__2.y = obj.color.y;
            baseShaderColor__2.z = obj.color.z;
            baseShaderColor__2.w = obj.color.w * this.globalAlpha;
        }
        var baseShaderAbsoluteMatrixA__: h3d.Vector = this.baseShader.absoluteMatrixA__;
        baseShaderAbsoluteMatrixA__.x = tile.width * obj.matA;
        baseShaderAbsoluteMatrixA__.y = tile.height * obj.matC;
        baseShaderAbsoluteMatrixA__.z = obj.absX + tile.dx * obj.matA + tile.dy * obj.matC;
        baseShaderAbsoluteMatrixA__.w = 1.0;
        var baseShaderAbsoluteMatrixB__: h3d.Vector = this.baseShader.absoluteMatrixB__;
        baseShaderAbsoluteMatrixB__.x = tile.width * obj.matB;
        baseShaderAbsoluteMatrixB__.y = tile.height * obj.matD;
        baseShaderAbsoluteMatrixB__.z = obj.absY + tile.dx * obj.matB + tile.dy * obj.matD;
        baseShaderAbsoluteMatrixB__.w = 1.0;
        var baseShaderUvPos__: h3d.Vector = this.baseShader.uvPos__;
        baseShaderUvPos__.x = tile.u;
        baseShaderUvPos__.y = tile.v;
        baseShaderUvPos__.z = tile.u2 - tile.u;
        baseShaderUvPos__.w = tile.v2 - tile.v;
        this.beforeDraw();
        if (this.fixedBuffer == null || this.fixedBuffer.isDisposed()) {
            this.fixedBuffer = new h3d.Buffer(4, 8, [h3d.BufferFlag.Quads, h3d.BufferFlag.RawFormat], null);
            var k: Array<Single> = new Array<Single>();
            if (0 < 0 && k.length < 0) {
                var41 = 0.0;
                k[0 - 1] = var41;
            }
            var v: Int = 0;
            k.push(v);
            v = 0;
            k.push(v);
            v = 0;
            k.push(v);
            var v: Int = 0;
            for (v_it in [0, 1]) {
                v = v_it;
                k.push(v);
            }
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            var v: Int = 0;
            for (v_it in [0, 1]) {
                v = v_it;
                k.push(v);
            }
            var v: Int = 0;
            for (v_it in [0, 1]) {
                v = v_it;
                k.push(v);
            }
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            var v: Int = 0;
            for (v_it in [0, 1]) {
                v = v_it;
                k.push(v);
            }
            var v: Int = 0;
            for (v_it in [0, 1]) {
                v = v_it;
                k.push(v);
            }
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            v = 1;
            k.push(v);
            this.fixedBuffer.uploadVector(k, 0, 4);
        }
        var engine2: h3d.Engine = this.engine;
        engine2.renderBuffer(this.fixedBuffer, engine2.mem.quadIndexes, 2, 0, -1);
        return true;
    }

    public function beginDraw(obj: h2d.Drawable, texture: h3d.mat.Texture, isRelative: Bool, hasUVPos: Bool = false): Bool {
        var s: hxsl.Shader;
        var prevInst: hxsl.SharedShader.ShaderInstance;
        if (this.onBeginDraw != null && !this.onBeginDraw(obj)) {
            return false;
        }
        var stride: Int = 8;
        var shaderChanged: Bool = false;
        var paramsChanged: Bool = false;
        var objShaders: hxsl.ShaderList = obj.shaders;
        var curShaders: hxsl.ShaderList = this.currentShaders.next;
        while (objShaders != null) {
            if (curShaders == null) {
                break;
            }
            s = objShaders.s;
            var t: hxsl.Shader = curShaders.s;
            var objShadersNext: hxsl.ShaderList = objShaders.next;
            objShaders = objShaders.next;
            var curShadersNext: hxsl.ShaderList = curShaders.next;
            curShaders = curShaders.next;
            prevInst = t.instance;
            if (s != t) {
                paramsChanged = true;
            }
            s.updateConstants(this.manager.globals);
            if (s.instance != prevInst) {
                shaderChanged = true;
            }
        }
        if (objShaders != null || curShaders != null || this.baseShader.isRelative__ != isRelative || this.baseShader.hasUVPos__ != hasUVPos || this.baseShader.killAlpha__ != this.killAlpha) {
            shaderChanged = true;
        }
        if (shaderChanged) {
            var baseShader2: h3d.shader.Base2d = this.baseShader;
            baseShader2.constModified = true;
            baseShader2.hasUVPos__ = hasUVPos;
            var baseShader3: h3d.shader.Base2d = this.baseShader;
            baseShader3.constModified = true;
            baseShader3.isRelative__ = isRelative;
            var baseShader4: h3d.shader.Base2d = this.baseShader;
            baseShader4.constModified = true;
            baseShader4.killAlpha__ = this.killAlpha;
            this.baseShader.updateConstants(this.manager.globals);
            this.baseShaderList.next = obj.shaders;
            this.initShaders(this.baseShaderList);
        } else {
            if (paramsChanged) {
                if (this.currentShaders != this.baseShaderList) {
                    throw "!";
                }
                this.currentShaders.next = obj.shaders;
            }
        }
        this.texture = texture;
        this.stride = stride;
        this.currentObj = obj;
        return true;
    }
}
