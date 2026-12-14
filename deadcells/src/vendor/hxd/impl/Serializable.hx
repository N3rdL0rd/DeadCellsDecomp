package hxd.impl;

@:native("h3d.mat.BaseMaterial")
class BaseMaterial extends hxd.impl.AnyProps implements NoSerializeSupport {
    public var passes: hxd.impl.Serializable.Pass;

    public function new(shader_: hxsl.Shader) {
        if (shader_ != null) {
            this.addPass(new hxd.impl.Serializable.Pass("default", null, null)).addShader(shader_);
        }
    }

    public function addPass(p: hxd.impl.Serializable.Pass): hxd.impl.Serializable.Pass {
        var prev: hxd.impl.Serializable.Pass = null;
        var cur: hxd.impl.Serializable.Pass = this.passes;
        while (cur != null) {
            prev = cur;
            cur = cur.nextPass;
        }
        if (prev == null) {
            this.passes = p;
        } else {
            prev.nextPass = p;
        }
        p.nextPass = null;
        return p;
    }

    public function removePass(p: hxd.impl.Serializable.Pass): Bool {
        var prev: hxd.impl.Serializable.Pass = null;
        var cur: hxd.impl.Serializable.Pass = this.passes;
        while (cur != null) {
            if (cur == p) {
                if (prev == null) {
                    this.passes = p.nextPass;
                } else {
                    prev.nextPass = p.nextPass;
                }
                p.nextPass = null;
                return true;
            }
            prev = cur;
            cur = cur.nextPass;
        }
        return false;
    }

    public function getPass(name: String): hxd.impl.Serializable.Pass {
        var p: hxd.impl.Serializable.Pass = this.passes;
        while (p != null) {
            if (p.name == name) {
                return p;
            }
            p = p.nextPass;
        }
        return null;
    }
}

@:native("h3d.mat.Stencil")
class Stencil implements NoSerializeSupport {
    public var maskBits: Int;
    public var opBits: Int;
    public var readMask: Int;
    public var writeMask: Int;
    public var reference: Int;
    public var frontTest: h3d.mat.Compare;
    public var frontPass: h3d.mat.StencilOp;
    public var frontSTfail: h3d.mat.StencilOp;
    public var frontDPfail: h3d.mat.StencilOp;
    public var backTest: h3d.mat.Compare;
    public var backPass: h3d.mat.StencilOp;
    public var backSTfail: h3d.mat.StencilOp;
    public var backDPfail: h3d.mat.StencilOp;

    public function new() {
        this.opBits = 0;
        this.maskBits = 0;
        this.setOp(h3d.mat.StencilOp.Keep, h3d.mat.StencilOp.Keep, h3d.mat.StencilOp.Keep);
        this.setFunc(h3d.mat.Compare.Always);
    }

    public function setFront(stfail: h3d.mat.StencilOp, dpfail: h3d.mat.StencilOp, pass: h3d.mat.StencilOp): Void {
        this.set_frontSTfail(stfail);
        this.set_frontDPfail(dpfail);
        this.set_frontPass(pass);
    }

    public function setBack(stfail: h3d.mat.StencilOp, dpfail: h3d.mat.StencilOp, pass: h3d.mat.StencilOp): Void {
        this.set_backSTfail(stfail);
        this.set_backDPfail(dpfail);
        this.set_backPass(pass);
    }

    public function setOp(stfail: h3d.mat.StencilOp, dpfail: h3d.mat.StencilOp, pass: h3d.mat.StencilOp): Void {
        this.setFront(stfail, dpfail, pass);
        this.setBack(stfail, dpfail, pass);
    }

    public function setFunc(f: h3d.mat.Compare, reference: Int = 0, readMask: Int = 255, writeMask: Int = 255): Void {
        this.set_frontTest(this.set_backTest(f));
        this.set_reference(reference);
        this.set_readMask(readMask);
        this.set_writeMask(writeMask);
    }

    public function set_readMask(v: Int): Int {
        this.maskBits = this.maskBits & -256 | (v & 255);
        this.readMask = v;
        return v;
    }

    public function set_writeMask(v: Int): Int {
        this.maskBits = this.maskBits & -65281 | (v & 255) << 8;
        this.writeMask = v;
        return v;
    }

    public function set_reference(v: Int): Int {
        this.maskBits = this.maskBits & -16711681 | (v & 255) << 16;
        this.reference = v;
        return v;
    }

    public function set_frontTest(v: h3d.mat.Compare): h3d.mat.Compare {
        this.opBits = this.opBits & -8 | Type.enumIndex(v);
        this.frontTest = v;
        return v;
    }

    public function set_frontPass(v: h3d.mat.StencilOp): h3d.mat.StencilOp {
        this.opBits = this.opBits & -57 | Type.enumIndex(v) << 3;
        this.frontPass = v;
        return v;
    }

    public function set_frontSTfail(v: h3d.mat.StencilOp): h3d.mat.StencilOp {
        this.opBits = this.opBits & -449 | Type.enumIndex(v) << 6;
        this.frontSTfail = v;
        return v;
    }

    public function set_frontDPfail(v: h3d.mat.StencilOp): h3d.mat.StencilOp {
        this.opBits = this.opBits & -3585 | Type.enumIndex(v) << 9;
        this.frontDPfail = v;
        return v;
    }

    public function set_backTest(v: h3d.mat.Compare): h3d.mat.Compare {
        this.opBits = this.opBits & -28673 | Type.enumIndex(v) << 12;
        this.backTest = v;
        return v;
    }

    public function set_backPass(v: h3d.mat.StencilOp): h3d.mat.StencilOp {
        this.opBits = this.opBits & -229377 | Type.enumIndex(v) << 15;
        this.backPass = v;
        return v;
    }

    public function set_backSTfail(v: h3d.mat.StencilOp): h3d.mat.StencilOp {
        this.opBits = this.opBits & -1835009 | Type.enumIndex(v) << 18;
        this.backSTfail = v;
        return v;
    }

    public function set_backDPfail(v: h3d.mat.StencilOp): h3d.mat.StencilOp {
        this.opBits = this.opBits & -14680065 | Type.enumIndex(v) << 21;
        this.backDPfail = v;
        return v;
    }
}

@:native("h3d.prim.Primitive")
class Primitive implements NoSerializeSupport {
    public var buffer: h3d.Buffer;
    public var indexes: h3d.Indexes;

    public function getBounds(): h3d.col.Bounds {
        throw "not implemented for " + Std.string(this);
    }

    public function alloc(engine: h3d.Engine): Void {
        throw "not implemented";
    }

    public function render(engine: h3d.Engine): Void {
        if (this.buffer == null || this.buffer.isDisposed()) {
            this.alloc(engine);
        }
        if (this.indexes == null) {
            if (this.buffer.flags & 4 != 0) {
                engine.renderBuffer(this.buffer, engine.mem.quadIndexes, 2, 0, -1);
            } else {
                engine.renderBuffer(this.buffer, engine.mem.triIndexes, 3, 0, -1);
            }
        } else {
            engine.renderIndexed(this.buffer, this.indexes);
        }
    }

    public function dispose(): Void {
        if (this.buffer != null) {
            this.buffer.dispose();
            this.buffer = null;
        }
        if (this.indexes != null) {
            this.indexes.dispose();
            this.indexes = null;
        }
    }

    public function toString(): String {
        return Type.getClassName(Type.getClass(this)).split(".").pop();
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}

@:native("h3d.anim.Animation")
class Animation implements NoSerializeSupport {
    public var name: String;
    public var frameCount: Int;
    public var sampling: Float;
    public var frame: Float;
    public var speed: Float;
    public var onAnimEnd: (Void -> Void);
    public var onEvent: ((String) -> Void);
    public var pause: Bool;
    public var loop: Bool;
    public var events: Array<Dynamic>;
    public var isInstance: Bool;
    public var objects: Array<h3d.anim.AnimatedObject>;
    public var lastEvent: Int;

    public function new(name: String, frameCount: Int, sampling: Float) {
        this.name = name;
        this.frameCount = frameCount;
        this.sampling = sampling;
        this.objects = ([] : Array<h3d.anim.AnimatedObject>);
        this.lastEvent = -1;
        this.frame = 0.0;
        this.speed = 1.0;
        this.loop = true;
        this.pause = false;
    }

    public function getPropValue(objectName: String, propName: String): Null<Float> {
        return null;
    }

    public function sync(decompose: Bool = false): Void {
        throw "assert";
    }

    public function isPlaying(): Bool {
        var var5: Float;
        if (!this.pause) {
            if (this.speed < 0.0) {
                var5 = -this.speed;
            } else {
                var5 = this.speed;
            }
        } else {
            return false;
        }
        return var5 > 1e-06;
    }

    public function endFrame(): Int {
        return this.frameCount;
    }

    public function update(dt: Float): Float {
        var oldF: Float;
        var oldDT: Float;
        var et: Float;
        if (!this.isInstance) {
            throw "You must instanciate this animation first";
        }
        if (!this.isPlaying()) {
            return 0.0;
        }
        if (this.events != null && this.onEvent != null) {
            var f0: Int = Std.int(this.frame);
            var f1: Int = Std.int(this.frame + dt * this.speed * this.sampling);
            if (f1 >= this.frameCount) {
                f1 = this.frameCount - 1;
            }
            var var34: Int = f1 + 1;
            for (f in f0...var34) {
                if (f == this.lastEvent) {
                    continue;
                }
                this.lastEvent = f;
                if (this.events[f] != null) {
                    oldF = this.frame;
                    oldDT = dt;
                    dt -= (f - this.frame) / (this.speed * this.sampling);
                    this.frame = f;
                    for (e in (cast this.events[f] : Array<String>)) {
                        this.onEvent(e);
                    }
                    if (this.frame != f || f != this.frameCount - 1) {
                        return dt;
                    }
                    this.frame = oldF;
                    dt = oldDT;
                    break;
                }
            }
        }
        if (this.onAnimEnd != null) {
            var end: Int = this.endFrame();
            if (this.speed == 0.0) {
                et = 0.0;
            } else {
                et = (end - this.frame) / (this.speed * this.sampling);
            }
            if (dt >= et && et > 0.0) {
                this.frame = end;
                dt -= et;
                this.onAnimEnd();
                if (this.frame == end && this.isPlaying()) {
                    if (this.loop) {
                        this.frame = 0.0;
                    } else {
                        dt = 0.0;
                    }
                }
                return dt;
            }
        }
        this.frame += dt * this.speed * this.sampling;
        var frame2: Float = this.frame;
        if (frame2 >= this.frameCount) {
            if (this.loop) {
                this.frame %= this.frameCount;
            } else {
                this.frame = this.frameCount;
            }
        }
        return 0.0;
    }
}

@:native("h3d.mat.Pass")
class Pass implements NoSerializeSupport {
    public var name: String;
    public var passId: Int;
    public var bits: Int;
    public var parentPass: hxd.impl.Serializable.Pass;
    public var parentShaders: hxsl.ShaderList;
    public var shaders: hxsl.ShaderList;
    public var nextPass: hxd.impl.Serializable.Pass;
    public var enableLights: Bool;
    public var dynamicParameters: Bool;
    public var isStatic: Bool;
    public var culling: h3d.mat.Face;
    public var depthWrite: Bool;
    public var depthTest: h3d.mat.Compare;
    public var blendSrc: h3d.mat.Blend;
    public var blendDst: h3d.mat.Blend;
    public var blendAlphaSrc: h3d.mat.Blend;
    public var blendAlphaDst: h3d.mat.Blend;
    public var blendOp: h3d.mat.Operation;
    public var blendAlphaOp: h3d.mat.Operation;
    public var colorMask: Int;
    public var stencil: hxd.impl.Serializable.Stencil;

    public function new(name: String, shaders: hxsl.ShaderList, parent: hxd.impl.Serializable.Pass) {
        this.bits = 0;
        this.parentPass = parent;
        this.shaders = shaders;
        this.setPassName(name);
        this.set_culling(h3d.mat.Face.Back);
        var var7: h3d.mat.Blend = h3d.mat.Blend.One;
        var var8: h3d.mat.Blend = h3d.mat.Blend.Zero;
        this.set_blendSrc(var7);
        this.set_blendAlphaSrc(var7);
        this.set_blendDst(var8);
        this.set_blendAlphaDst(var8);
        this.depth(true, h3d.mat.Compare.Less);
        this.set_blendOp(this.set_blendAlphaOp(h3d.mat.Operation.Add));
        this.colorMask = 15;
    }

    public function setPassName(name: String): Void {
        this.name = name;
        this.passId = cast(hxsl.Globals.allocID(name), Int);
    }

    public function setBlendMode(b: h2d.BlendMode): Void {
        switch (b) {
            case None:
                var var4: h3d.mat.Blend = h3d.mat.Blend.One;
                var var5: h3d.mat.Blend = h3d.mat.Blend.Zero;
                this.set_blendSrc(var4);
                this.set_blendAlphaSrc(var4);
                this.set_blendDst(var5);
                this.set_blendAlphaDst(var5);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case Alpha:
                var var14: h3d.mat.Blend = h3d.mat.Blend.SrcAlpha;
                var var15: h3d.mat.Blend = h3d.mat.Blend.OneMinusSrcAlpha;
                this.set_blendSrc(var14);
                this.set_blendAlphaSrc(var14);
                this.set_blendDst(var15);
                this.set_blendAlphaDst(var15);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case Add:
                var var24: h3d.mat.Blend = h3d.mat.Blend.SrcAlpha;
                var var25: h3d.mat.Blend = h3d.mat.Blend.One;
                this.set_blendSrc(var24);
                this.set_blendAlphaSrc(var24);
                this.set_blendDst(var25);
                this.set_blendAlphaDst(var25);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case AlphaAdd:
                var var34: h3d.mat.Blend = h3d.mat.Blend.One;
                var var35: h3d.mat.Blend = h3d.mat.Blend.OneMinusSrcAlpha;
                this.set_blendSrc(var34);
                this.set_blendAlphaSrc(var34);
                this.set_blendDst(var35);
                this.set_blendAlphaDst(var35);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case SoftAdd:
                var var44: h3d.mat.Blend = h3d.mat.Blend.OneMinusDstColor;
                var var45: h3d.mat.Blend = h3d.mat.Blend.One;
                this.set_blendSrc(var44);
                this.set_blendAlphaSrc(var44);
                this.set_blendDst(var45);
                this.set_blendAlphaDst(var45);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case Multiply:
                var var54: h3d.mat.Blend = h3d.mat.Blend.DstColor;
                var var55: h3d.mat.Blend = h3d.mat.Blend.Zero;
                this.set_blendSrc(var54);
                this.set_blendAlphaSrc(var54);
                this.set_blendDst(var55);
                this.set_blendAlphaDst(var55);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case Erase:
                var var64: h3d.mat.Blend = h3d.mat.Blend.Zero;
                var var65: h3d.mat.Blend = h3d.mat.Blend.OneMinusSrcColor;
                this.set_blendSrc(var64);
                this.set_blendAlphaSrc(var64);
                this.set_blendDst(var65);
                this.set_blendAlphaDst(var65);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case Screen:
                var var74: h3d.mat.Blend = h3d.mat.Blend.One;
                var var75: h3d.mat.Blend = h3d.mat.Blend.OneMinusSrcColor;
                this.set_blendSrc(var74);
                this.set_blendAlphaSrc(var74);
                this.set_blendDst(var75);
                this.set_blendAlphaDst(var75);
                this.set_blendOp(h3d.mat.Operation.Add);
                this.set_blendAlphaOp(h3d.mat.Operation.Add);
            case Sub:
                var var84: h3d.mat.Blend = h3d.mat.Blend.SrcAlpha;
                var var85: h3d.mat.Blend = h3d.mat.Blend.One;
                this.set_blendSrc(var84);
                this.set_blendAlphaSrc(var84);
                this.set_blendDst(var85);
                this.set_blendAlphaDst(var85);
                this.set_blendOp(h3d.mat.Operation.ReverseSub);
                this.set_blendAlphaOp(h3d.mat.Operation.ReverseSub);
            case Max:
                this.set_blendSrc(h3d.mat.Blend.Zero);
                this.set_blendAlphaSrc(h3d.mat.Blend.Zero);
                this.set_blendDst(h3d.mat.Blend.Zero);
                this.set_blendAlphaDst(h3d.mat.Blend.Zero);
                this.set_blendAlphaSrc(h3d.mat.Blend.Zero);
                this.set_blendAlphaDst(h3d.mat.Blend.Zero);
                this.set_blendAlphaOp(h3d.mat.Operation.Max);
                this.set_blendOp(h3d.mat.Operation.Max);
            case Min:
                this.set_blendSrc(h3d.mat.Blend.Zero);
                this.set_blendAlphaSrc(h3d.mat.Blend.Zero);
                this.set_blendDst(h3d.mat.Blend.Zero);
                this.set_blendAlphaDst(h3d.mat.Blend.Zero);
                this.set_blendAlphaSrc(h3d.mat.Blend.Zero);
                this.set_blendAlphaDst(h3d.mat.Blend.Zero);
                this.set_blendAlphaOp(h3d.mat.Operation.Min);
                this.set_blendOp(h3d.mat.Operation.Min);
        }
    }

    public function depth(write: Bool, test: h3d.mat.Compare): Void {
        this.set_depthWrite(write);
        this.set_depthTest(test);
    }

    public function addShader(s: hxsl.Shader): hxsl.Shader {
        if (s == null) {
            return null;
        }
        this.shaders = hxsl.ShaderList.addSort(s, this.shaders);
        return s;
    }

    public function removeShader(s: hxsl.Shader): Bool {
        var sl: hxsl.ShaderList = this.shaders;
        var prev: { var next: hxsl.ShaderList; } = null;
        while (sl != null) {
            if (sl.s == s) {
                if (prev == null) {
                    this.shaders = sl.next;
                } else {
                    prev.next = sl.next;
                }
                return true;
            }
            prev = sl;
            sl = sl.next;
        }
        return false;
    }

    public function getShadersRec(): hxsl.ShaderList {
        if (this.parentPass == null || this.parentShaders == this.parentPass.shaders) {
            return this.shaders;
        }
        var s: hxsl.ShaderList = this.shaders;
        var prev: hxsl.ShaderList = null;
        while (s != null) {
            if (s == this.parentShaders) {
                break;
            }
            prev = s;
            s = s.next;
        }
        this.parentShaders = this.parentPass.shaders;
        if (prev == null) {
            this.shaders = this.parentShaders;
        } else {
            prev.next = this.parentShaders;
        }
        return this.shaders;
    }

    public function set_culling(v: h3d.mat.Face): h3d.mat.Face {
        this.bits = this.bits & -4 | Type.enumIndex(v);
        this.culling = v;
        return v;
    }

    public function set_depthWrite(v: Bool): Bool {
        this.bits = this.bits & -5 | (v ? 1 : 0) << 2;
        this.depthWrite = v;
        return v;
    }

    public function set_depthTest(v: h3d.mat.Compare): h3d.mat.Compare {
        this.bits = this.bits & -57 | Type.enumIndex(v) << 3;
        this.depthTest = v;
        return v;
    }

    public function set_blendSrc(v: h3d.mat.Blend): h3d.mat.Blend {
        this.bits = this.bits & -961 | Type.enumIndex(v) << 6;
        this.blendSrc = v;
        return v;
    }

    public function set_blendDst(v: h3d.mat.Blend): h3d.mat.Blend {
        this.bits = this.bits & -15361 | Type.enumIndex(v) << 10;
        this.blendDst = v;
        return v;
    }

    public function set_blendAlphaSrc(v: h3d.mat.Blend): h3d.mat.Blend {
        this.bits = this.bits & -245761 | Type.enumIndex(v) << 14;
        this.blendAlphaSrc = v;
        return v;
    }

    public function set_blendAlphaDst(v: h3d.mat.Blend): h3d.mat.Blend {
        this.bits = this.bits & -3932161 | Type.enumIndex(v) << 18;
        this.blendAlphaDst = v;
        return v;
    }

    public function set_blendOp(v: h3d.mat.Operation): h3d.mat.Operation {
        this.bits = this.bits & -29360129 | Type.enumIndex(v) << 22;
        this.blendOp = v;
        return v;
    }

    public function set_blendAlphaOp(v: h3d.mat.Operation): h3d.mat.Operation {
        this.bits = this.bits & -234881025 | Type.enumIndex(v) << 25;
        this.blendAlphaOp = v;
        return v;
    }
}

@:native("h3d.scene.Object")
class Object implements NoSerializeSupport {
    public var flags: Int;
    public var children: Array<hxd.impl.Serializable.Object>;
    public var parent: hxd.impl.Serializable.Object;
    public var name: String;
    public var x: Float;
    public var y: Float;
    public var z: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var scaleZ: Float;
    public var follow: hxd.impl.Serializable.Object;
    public var defaultTransform: h3d.Matrix;
    public var currentAnimation: hxd.impl.Serializable.Animation;
    public var absPos: h3d.Matrix;
    public var invPos: h3d.Matrix;
    public var qRot: h3d.Quat;
    public var lastFrame: Int;

    public function new(parent: hxd.impl.Serializable.Object) {
        this.flags = 0;
        this.absPos = new h3d.Matrix();
        this.absPos.identity();
        this.x = 0.0;
        if (true) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.y = 0.0;
        if (true) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.z = 0.0;
        if (true) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.scaleX = 1.0;
        if (true) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.scaleY = 1.0;
        if (true) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.scaleZ = 1.0;
        if (true) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.qRot = new h3d.Quat();
        if (this.follow != null) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.flags = this.flags | 2;
        this.children = ([] : Array<hxd.impl.Serializable.Object>);
        if (parent != null) {
            parent.addChild(this);
        }
    }

    public function localToGlobal(pt: h3d.Vector): h3d.Vector {
        this.syncPos();
        if (pt == null) {
            pt = new h3d.Vector();
        }
        var absPos2: h3d.Matrix = this.absPos;
        var var25: Float = pt.x * absPos2._11 + pt.y * absPos2._21 + pt.z * absPos2._31 + pt.w * absPos2._41;
        var var39: Float = pt.x * absPos2._12 + pt.y * absPos2._22 + pt.z * absPos2._32 + pt.w * absPos2._42;
        var var53: Float = pt.x * absPos2._13 + pt.y * absPos2._23 + pt.z * absPos2._33 + pt.w * absPos2._43;
        pt.x = var25;
        pt.y = var39;
        pt.z = var53;
        return pt;
    }

    public function getInvPos(): h3d.Matrix {
        this.syncPos();
        if (this.invPos == null) {
            this.invPos = new h3d.Matrix();
            this.invPos._44 = 0.0;
        }
        if (this.invPos._44 == 0.0) {
            this.invPos.inverse3x4(this.absPos);
        }
        return this.invPos;
    }

    public function addChild(o: hxd.impl.Serializable.Object): Void {
        this.addChildAt(o, this.children.length);
    }

    public function addChildAt(o: hxd.impl.Serializable.Object, pos: Int): Void {
        if (pos < 0) {
            pos = 0;
        }
        if (this.children.length < pos) {
            pos = this.children.length;
        }
        var p: hxd.impl.Serializable.Object = this;
        while (p != null) {
            if (p == o) {
                throw "Recursive addChild";
            }
            p = p.parent;
        }
        if (o.parent != null) {
            var old: Bool = o.flags & 32 != 0;
            o.flags = o.flags & (32 ^ -1);
            o.parent.removeChild(o);
            if (old) {
                o.flags = o.flags | 32;
            } else {
                o.flags = o.flags & (32 ^ -1);
            }
        }
        this.children.insert(pos, o);
        if (this.flags & 32 == 0 && o.flags & 32 != 0) {
            o.onRemove();
        }
        o.parent = this;
        if (true) {
            o.flags = o.flags | 1;
        } else {
            o.flags = o.flags & (1 ^ -1);
        }
        if (this.flags & 32 != 0) {
            if (o.flags & 32 == 0) {
                o.onAdd();
            } else {
                o.onParentChanged();
            }
        }
    }

    public function iterVisibleMeshes(callb: ((h3d.scene.Mesh) -> Void)): Void {
        if (this.flags & 2 == 0 || this.flags & 4 != 0 && this.flags & 128 != 0) {
            return;
        }
        if (this.flags & 4 == 0) {
            var m: h3d.scene.Mesh = Std.downcast(this, h3d.scene.Mesh);
            if (m != null) {
                callb(m);
            }
        }
        for (o in this.children) {
            o.iterVisibleMeshes(callb);
        }
    }

    public function onParentChanged(): Void {
        for (c in this.children) {
            c.onParentChanged();
        }
    }

    public function onAdd(): Void {
        this.flags = this.flags | 32;
        for (c in this.children) {
            c.onAdd();
        }
    }

    public function onRemove(): Void {
        this.flags = this.flags & (32 ^ -1);
        for (c in this.children) {
            c.onRemove();
        }
    }

    public function removeChild(o: hxd.impl.Serializable.Object): Void {
        if (this.children.remove(o)) {
            if (o.flags & 32 != 0) {
                o.onRemove();
            }
            o.parent = null;
            if (true) {
                o.flags = o.flags | 1;
            } else {
                o.flags = o.flags & (1 ^ -1);
            }
        }
    }

    public function getScene(): h3d.scene.Scene {
        var p: hxd.impl.Serializable.Object = this;
        while (p.parent != null) {
            p = p.parent;
        }
        return Std.downcast(p, h3d.scene.Scene);
    }

    public function getAbsPos(): h3d.Matrix {
        this.syncPos();
        return this.absPos;
    }

    public function draw(ctx: h3d.scene.RenderContext): Void {
    }

    public function calcAbsPos(): Void {
        var absPos11: h3d.Matrix;
        var var80: Float;
        var var82: Float;
        var absPos12: h3d.Matrix;
        var var85: Float;
        var var88: Float;
        var absPos13: h3d.Matrix;
        var var91: Float;
        var var94: Float;
        var absPos14: h3d.Matrix;
        var absPos15: h3d.Matrix;
        var parentAbsPos: h3d.Matrix;
        var var108: Float;
        var var109: Float;
        var var11: Float;
        var var12: Float;
        var var13: Float;
        var var14: Float;
        var var15: Float;
        var var16: Float;
        var var17: Float;
        var var18: Float;
        var var19: Float;
        var var20: Float;
        var var21: Float;
        var var22: Float;
        var var23: Float;
        var var24: Float;
        var var25: Float;
        var var26: Float;
        var var27: Float;
        var var28: Float;
        var var29: Float;
        var var30: Float;
        var var31: Float;
        var var32: Float;
        this.qRot.toMatrix(this.absPos);
        var absPos2: h3d.Matrix = this.absPos;
        absPos2._11 *= this.scaleX;
        var absPos3: h3d.Matrix = this.absPos;
        absPos3._12 *= this.scaleX;
        var absPos4: h3d.Matrix = this.absPos;
        absPos4._13 *= this.scaleX;
        var absPos5: h3d.Matrix = this.absPos;
        absPos5._21 *= this.scaleY;
        var absPos6: h3d.Matrix = this.absPos;
        absPos6._22 *= this.scaleY;
        var absPos7: h3d.Matrix = this.absPos;
        absPos7._23 *= this.scaleY;
        var absPos8: h3d.Matrix = this.absPos;
        absPos8._31 *= this.scaleZ;
        var absPos9: h3d.Matrix = this.absPos;
        absPos9._32 *= this.scaleZ;
        var absPos10: h3d.Matrix = this.absPos;
        absPos10._33 *= this.scaleZ;
        this.absPos._41 = this.x;
        this.absPos._42 = this.y;
        this.absPos._43 = this.z;
        if (this.follow != null) {
            this.follow.syncPos();
            if (this.flags & 8 != 0) {
                absPos11 = this.absPos;
                var80 = absPos11._41;
                var82 = this.follow.absPos._41;
                absPos11._41 = var80 + var82;
                absPos12 = this.absPos;
                var85 = absPos12._42;
                var88 = this.follow.absPos._42;
                absPos12._42 = var85 + var88;
                absPos13 = this.absPos;
                var91 = absPos13._43;
                var94 = this.follow.absPos._43;
                absPos13._43 = var91 + var94;
            } else {
                this.absPos.multiply3x4(this.absPos, this.follow.absPos);
            }
        } else {
            if (this.parent != null && this.flags & 2048 == 0) {
                absPos14 = this.absPos;
                absPos15 = this.absPos;
                parentAbsPos = this.parent.absPos;
                var108 = absPos15._11;
                var109 = absPos15._12;
                var11 = absPos15._13;
                var12 = absPos15._21;
                var13 = absPos15._22;
                var14 = absPos15._23;
                var15 = absPos15._31;
                var16 = absPos15._32;
                var17 = absPos15._33;
                var18 = absPos15._41;
                var19 = absPos15._42;
                var20 = absPos15._43;
                var21 = parentAbsPos._11;
                var22 = parentAbsPos._12;
                var23 = parentAbsPos._13;
                var24 = parentAbsPos._21;
                var25 = parentAbsPos._22;
                var26 = parentAbsPos._23;
                var27 = parentAbsPos._31;
                var28 = parentAbsPos._32;
                var29 = parentAbsPos._33;
                var30 = parentAbsPos._41;
                var31 = parentAbsPos._42;
                var32 = parentAbsPos._43;
                absPos14._11 = var108 * var21 + var109 * var24 + var11 * var27;
                absPos14._12 = var108 * var22 + var109 * var25 + var11 * var28;
                absPos14._13 = var108 * var23 + var109 * var26 + var11 * var29;
                absPos14._14 = 0.0;
                absPos14._21 = var12 * var21 + var13 * var24 + var14 * var27;
                absPos14._22 = var12 * var22 + var13 * var25 + var14 * var28;
                absPos14._23 = var12 * var23 + var13 * var26 + var14 * var29;
                absPos14._24 = 0.0;
                absPos14._31 = var15 * var21 + var16 * var24 + var17 * var27;
                absPos14._32 = var15 * var22 + var16 * var25 + var17 * var28;
                absPos14._33 = var15 * var23 + var16 * var26 + var17 * var29;
                absPos14._34 = 0.0;
                absPos14._41 = var18 * var21 + var19 * var24 + var20 * var27 + var30;
                absPos14._42 = var18 * var22 + var19 * var25 + var20 * var28 + var31;
                absPos14._43 = var18 * var23 + var19 * var26 + var20 * var29 + var32;
                absPos14._44 = 1.0;
            }
        }
        if (this.defaultTransform != null) {
            var absPos16: h3d.Matrix = this.absPos;
            var defaultTransform2: h3d.Matrix = this.defaultTransform;
            var absPos17: h3d.Matrix = this.absPos;
            var var179: Float = defaultTransform2._11;
            var var180: Float = defaultTransform2._12;
            var var181: Float = defaultTransform2._13;
            var var182: Float = defaultTransform2._21;
            var var183: Float = defaultTransform2._22;
            var var184: Float = defaultTransform2._23;
            var var185: Float = defaultTransform2._31;
            var var186: Float = defaultTransform2._32;
            var var187: Float = defaultTransform2._33;
            var var188: Float = defaultTransform2._41;
            var var189: Float = defaultTransform2._42;
            var var190: Float = defaultTransform2._43;
            var var191: Float = absPos17._11;
            var var192: Float = absPos17._12;
            var var193: Float = absPos17._13;
            var var194: Float = absPos17._21;
            var var195: Float = absPos17._22;
            var var196: Float = absPos17._23;
            var var197: Float = absPos17._31;
            var var198: Float = absPos17._32;
            var var199: Float = absPos17._33;
            var var200: Float = absPos17._41;
            var var201: Float = absPos17._42;
            var var202: Float = absPos17._43;
            absPos16._11 = var179 * var191 + var180 * var194 + var181 * var197;
            absPos16._12 = var179 * var192 + var180 * var195 + var181 * var198;
            absPos16._13 = var179 * var193 + var180 * var196 + var181 * var199;
            absPos16._14 = 0.0;
            absPos16._21 = var182 * var191 + var183 * var194 + var184 * var197;
            absPos16._22 = var182 * var192 + var183 * var195 + var184 * var198;
            absPos16._23 = var182 * var193 + var183 * var196 + var184 * var199;
            absPos16._24 = 0.0;
            absPos16._31 = var185 * var191 + var186 * var194 + var187 * var197;
            absPos16._32 = var185 * var192 + var186 * var195 + var187 * var198;
            absPos16._33 = var185 * var193 + var186 * var196 + var187 * var199;
            absPos16._34 = 0.0;
            absPos16._41 = var188 * var191 + var189 * var194 + var190 * var197 + var200;
            absPos16._42 = var188 * var192 + var189 * var195 + var190 * var198 + var201;
            absPos16._43 = var188 * var193 + var189 * var196 + var190 * var199 + var202;
            absPos16._44 = 1.0;
        }
        if (this.invPos != null) {
            this.invPos._44 = 0.0;
        }
    }

    public function sync(ctx: h3d.scene.RenderContext): Void {
    }

    public function syncRec(ctx: h3d.scene.RenderContext): Void {
        var c: hxd.impl.Serializable.Object;
        var var71: hxd.impl.Serializable.Object;
        if (this.currentAnimation != null) {
            var old: hxd.impl.Serializable.Object = this.parent;
            var dt: Float = ctx.elapsedTime;
            while (dt > 0.0) {
                if (this.currentAnimation == null) {
                    break;
                }
                dt = this.currentAnimation.update(dt);
            }
            if (this.currentAnimation != null && (ctx.visibleFlag && this.flags & 2 != 0 && this.flags & 4 == 0 || this.flags & 64 != 0)) {
                this.currentAnimation.sync();
            }
            if (this.parent == null && old != null) {
                return;
            }
        }
        var old1: Bool = ctx.visibleFlag;
        if (this.flags & 2 == 0 || this.flags & 4 != 0 && this.flags & 128 != 0) {
            ctx.visibleFlag = false;
        }
        var changed: Bool = this.flags & 1 != 0;
        if (changed) {
            this.calcAbsPos();
        }
        this.sync(ctx);
        if (this.follow != null) {
            this.flags = this.flags | 1;
        } else {
            this.flags = this.flags & (1 ^ -1);
        }
        this.lastFrame = ctx.frame;
        var p: Int = 0;
        var len: Int = this.children.length;
        while (p < len) {
            c = this.children[p];
            if (c == null) {
                break;
            }
            if (c.lastFrame != ctx.frame) {
                if (changed) {
                    if (true) {
                        c.flags = c.flags | 1;
                    } else {
                        c.flags = c.flags & (1 ^ -1);
                    }
                }
                c.syncRec(ctx);
            }
            var71 = this.children[p];
            if (var71 != c) {
                p = 0;
                len = this.children.length;
            } else {
                p++;
            }
        }
        ctx.visibleFlag = old1;
    }

    public function syncPos(): Void {
        if (this.parent != null) {
            this.parent.syncPos();
        }
        var var14: Int = this.flags & 1;
        if (var14 != 0) {
            if (this.follow != null) {
                this.flags = this.flags | 1;
            } else {
                this.flags = this.flags & (1 ^ -1);
            }
            this.calcAbsPos();
            for (c in this.children) {
                if (true) {
                    c.flags = c.flags | 1;
                } else {
                    c.flags = c.flags & (1 ^ -1);
                }
            }
        }
    }

    public function emit(ctx: h3d.scene.RenderContext): Void {
    }

    public function emitRec(ctx: h3d.scene.RenderContext): Void {
        if (this.flags & 2 == 0 || this.flags & 4 != 0 && this.flags & 128 != 0) {
            return;
        }
        var var28: Int = this.flags & 1;
        if (var28 != 0) {
            if (this.currentAnimation != null) {
                this.currentAnimation.sync();
            }
            if (this.follow != null) {
                this.flags = this.flags | 1;
            } else {
                this.flags = this.flags & (1 ^ -1);
            }
            this.calcAbsPos();
            for (c in this.children) {
                if (true) {
                    c.flags = c.flags | 1;
                } else {
                    c.flags = c.flags & (1 ^ -1);
                }
            }
        }
        if (this.flags & 4 == 0) {
            this.emit(ctx);
        }
        for (c in this.children) {
            c.emitRec(ctx);
        }
    }
}

private interface NoSerializeSupport {
}

@:native("h3d.col.Collider")
interface Collider extends NoSerializeSupport {
    function rayIntersection(a0: h3d.col.Ray, a1: Bool): Float;
}
