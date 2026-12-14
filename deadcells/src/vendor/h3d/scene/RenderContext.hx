package h3d.scene;

class RenderContext extends h3d.impl.RenderContext {
    public var camera: h3d.Camera;
    public var scene: h3d.scene.Scene;
    public var drawPass: h3d.pass.Object;
    public var computingStatic: Bool;
    public var sharedGlobals: Array<SharedGlobal>;
    public var lightSystem: h3d.scene.LightSystem;
    public var uploadParams: (Void -> Void);
    public var extraShaders: hxsl.ShaderList;
    public var visibleFlag: Bool;
    public var pool: h3d.pass.Object;
    public var firstAlloc: h3d.pass.Object;
    public var cachedShaderList: Array<hxsl.ShaderList>;
    public var cachedPos: Int;
    public var passes: h3d.pass.Object;
    public var lights: h3d.scene.Light;

    public function new() {
        super();
        this.cachedShaderList = ([] : Array<hxsl.ShaderList>);
    }

    public function start(): Void {
        this.sharedGlobals = ([] : Array<SharedGlobal>);
        this.lights = null;
        this.drawPass = null;
        this.passes = null;
        this.lights = null;
        this.uploadParams = null;
        this.cachedPos = 0;
        this.visibleFlag = true;
        this.time += this.elapsedTime;
        this.frame++;
    }

    public function setGlobalID(gid: Int, value: Dynamic): Void {
        for (g in this.sharedGlobals) {
            if (g.gid == gid) {
                g.value = value;
                return;
            }
        }
        this.sharedGlobals.push(new SharedGlobal(gid, value));
    }

    public function emitPass(pass: hxd.impl.Serializable.Pass, obj: hxd.impl.Serializable.Object): h3d.pass.Object {
        var o: h3d.pass.Object = this.pool;
        if (o == null) {
            o = new h3d.pass.Object();
            o.nextAlloc = this.firstAlloc;
            this.firstAlloc = o;
        } else {
            this.pool = o.nextAlloc;
        }
        o.pass = pass;
        o.obj = obj;
        o.next = this.passes;
        this.passes = o;
        return o;
    }

    public function allocShaderList(s: hxsl.Shader, next: hxsl.ShaderList): hxsl.ShaderList {
        var sl: hxsl.ShaderList = this.cachedShaderList[this.cachedPos++];
        if (sl == null) {
            sl = new hxsl.ShaderList(null, null);
            var cachedShaderList2: Array<hxsl.ShaderList> = cast this.cachedShaderList;
            var var18: Int = this.cachedPos - 1;
            cachedShaderList2[var18] = sl;
        }
        sl.s = s;
        sl.next = next;
        return sl;
    }

    public function emitLight(l: h3d.scene.Light): Void {
        l.next = this.lights;
        this.lights = l;
    }

    public function done(): Void {
        this.drawPass = null;
        this.uploadParams = null;
        var p: h3d.pass.Object = this.firstAlloc;
        while (p != null) {
            p.obj = null;
            p.pass = null;
            p.shader = null;
            p.shaders = null;
            p.next = null;
            p.index = 0;
            p.texture = 0;
            p = p.nextAlloc;
        }
        this.pool = this.firstAlloc;
        for (c in this.cachedShaderList) {
            c.s = null;
            c.next = null;
        }
        this.passes = null;
        this.lights = null;
    }
}

private class SharedGlobal {
    public var gid: Int;
    public var value: Dynamic;

    public function new(gid: Int, value: Dynamic) {
        this.gid = gid;
        this.value = value;
    }
}
