package h3d.scene;

class Renderer extends hxd.impl.AnyProps {
    public var defaultPass: h3d.pass.Base;
    public var passObjects: haxe.ds.StringMap<h3d.scene.Renderer.PassObjects>;
    public var allPasses: Array<h3d.pass.Base>;
    public var ctx: h3d.scene.RenderContext;
    public var hasSetTarget: Bool;

    public function new() {
        this.hasSetTarget = false;
        this.allPasses = ([] : Array<h3d.pass.Base>);
        this.passObjects = new haxe.ds.StringMap<h3d.scene.Renderer.PassObjects>();
        super.set_props(super.getDefaultProps(null));
    }

    public function depthSort(passes: h3d.pass.Object, frontToBack: Bool = false): h3d.pass.Object {
        var var60: h3d.pass.Object;
        var var61: h3d.pass.Object;
        var var22: Int;
        var var62: h3d.pass.Object;
        var var64: Int;
        var var65: Int;
        var next2: h3d.pass.Object;
        var var66: Int;
        var var70: h3d.pass.Object;
        var next3: h3d.pass.Object;
        var var74: Int;
        var var76: h3d.pass.Object;
        var next4: h3d.pass.Object;
        var var92: Int;
        var next5: h3d.pass.Object;
        var var103: h3d.pass.Object;
        var var108: Int;
        var var110: h3d.pass.Object;
        var next7: h3d.pass.Object;
        var p: h3d.pass.Object = passes;
        var cam: h3d.Matrix = this.ctx.camera.m;
        while (p != null) {
            var pObj: hxd.impl.Serializable.Object = p.obj;
            var var28: Float = p.obj.absPos._41 * cam._13;
            var pObj2: hxd.impl.Serializable.Object = p.obj;
            var var33: Float = var28 + p.obj.absPos._42 * cam._23;
            var pObj3: hxd.impl.Serializable.Object = p.obj;
            var z: Float = var33 + p.obj.absPos._43 * cam._33 + cam._43;
            var pObj4: hxd.impl.Serializable.Object = p.obj;
            var var45: Float = p.obj.absPos._41 * cam._14;
            var pObj5: hxd.impl.Serializable.Object = p.obj;
            var var50: Float = var45 + p.obj.absPos._42 * cam._24;
            var pObj6: hxd.impl.Serializable.Object = p.obj;
            var w: Float = var50 + p.obj.absPos._43 * cam._34 + cam._44;
            p.depth = z / w;
            p = p.next;
        }
        if (frontToBack) {
            var var59: h3d.pass.Object = passes;
            if (passes == null) {
                return null;
            }
            var var17: Int = 1;
            while (true) {
                var60 = var59;
                var59 = null;
                var61 = null;
                var22 = 0;
                while (var60 != null) {
                    var22++;
                    var62 = var60;
                    var64 = 0;
                    var65 = 0;
                    while (var65 < var17) {
                        var65++;
                        var64++;
                        next2 = var62.next;
                        var62 = next2;
                        if (next2 == null) {
                            break;
                        }
                    }
                    var66 = var17;
                    while (var64 > 0 || var66 > 0 && var62 != null) {
                        if (var64 == 0) {
                            var70 = var62;
                            next3 = var62.next;
                            var62 = var62.next;
                            var66--;
                        } else {
                            if (var66 != 0 && var62 != null) {
                                var74 = (var62.depth < var60.depth ? 1 : -1);
                                if (var74 <= 0) {
                                    var70 = var60;
                                    var76 = var60.next;
                                    var60 = var76;
                                    var64--;
                                } else {
                                    var70 = var62;
                                    next4 = var62.next;
                                    var62 = var62.next;
                                    var66--;
                                }
                            } else {
                                var70 = var60;
                                var76 = var60.next;
                                var60 = var76;
                                var64--;
                            }
                        }
                        if (var61 != null) {
                            var61.next = var70;
                        } else {
                            var59 = var70;
                        }
                        var61 = var70;
                    }
                    var60 = var62;
                }
                var61.next = null;
                if (var22 <= 1) {
                    break;
                }
                var17 *= 2;
            }
            return var59;
        }
        var var81: h3d.pass.Object = passes;
        if (passes == null) {
            return null;
        }
        var var83: Int = 1;
        while (true) {
            var var87: h3d.pass.Object = var81;
            var81 = null;
            var var90: h3d.pass.Object = null;
            var92 = 0;
            while (var87 != null) {
                var92++;
                var var93: h3d.pass.Object = var87;
                var var95: Int = 0;
                var var96: Int = 0;
                while (var96 < var83) {
                    var96++;
                    var95++;
                    next5 = var93.next;
                    var93 = next5;
                    if (next5 == null) {
                        break;
                    }
                }
                var var99: Int = var83;
                while (var95 > 0 || var99 > 0 && var93 != null) {
                    if (var95 == 0) {
                        var103 = var93;
                        var next6: h3d.pass.Object = var93.next;
                        var93 = var93.next;
                        var99--;
                    } else {
                        if (var99 != 0 && var93 != null) {
                            var108 = (var93.depth < var87.depth ? -1 : 1);
                            if (var108 <= 0) {
                                var103 = var87;
                                var110 = var87.next;
                                var87 = var110;
                                var95--;
                            } else {
                                var103 = var93;
                                next7 = var93.next;
                                var93 = var93.next;
                                var99--;
                            }
                        } else {
                            var103 = var87;
                            var110 = var87.next;
                            var87 = var110;
                            var95--;
                        }
                    }
                    if (var90 != null) {
                        var90.next = var103;
                    } else {
                        var81 = var103;
                    }
                    var90 = var103;
                }
                var87 = var93;
            }
            var90.next = null;
            if (var92 <= 1) {
                break;
            }
            var83 *= 2;
        }
        return var81;
    }

    public function resetTarget(): Void {
        if (this.hasSetTarget) {
            this.ctx.engine.popTarget();
            this.hasSetTarget = false;
        }
    }

    public function has(name: String): Bool {
        return this.passObjects.get(name) != null;
    }

    public function get(name: String): h3d.pass.Object {
        var p: h3d.scene.Renderer.PassObjects = this.passObjects.get(name);
        if (p == null) {
            return null;
        }
        p.rendered = true;
        return p.passes;
    }

    public function getSort(name: String, front2Back: Bool = false): h3d.pass.Object {
        var p: h3d.scene.Renderer.PassObjects = this.passObjects.get(name);
        if (p == null) {
            return null;
        }
        p.passes = this.depthSort(p.passes, front2Back);
        p.rendered = true;
        return p.passes;
    }

    public function render(): Void {
        throw "Not implemented";
    }

    public function computeStatic(): Void {
        throw "Not implemented";
    }

    public function start(): Void {
    }

    public function process(passes: Array<h3d.scene.Renderer.PassObjects>): Void {
        this.hasSetTarget = false;
        for (p in this.allPasses) {
            p.setContext(this.ctx);
        }
        var p1: h3d.scene.Renderer.PassObjects = null;
        for (p1_it in passes) {
            p1 = p1_it;
            this.passObjects.set(p1.name, p1);
        }
        this.ctx.textures.begin();
        if (this.ctx.computingStatic) {
            this.computeStatic();
        } else {
            this.render();
        }
        this.resetTarget();
        for (p1 in passes) {
            this.passObjects.set(p1.name, null);
        }
    }
}

class PassObjects {
    public var name: String;
    public var passes: h3d.pass.Object;
    public var rendered: Bool;

    public function new(name: String, passes: h3d.pass.Object) {
        this.name = name;
        this.passes = passes;
    }
}
