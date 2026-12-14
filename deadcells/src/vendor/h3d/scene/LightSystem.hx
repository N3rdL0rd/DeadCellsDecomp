package h3d.scene;

class LightSystem {
    public var maxLightsPerObject: Int;
    public var ambientShader: hxsl.Shader;
    public var lightCount: Int;
    public var ctx: h3d.scene.RenderContext;
    public var shadowLight: h3d.scene.Light;
    public var ambientLight: h3d.Vector;
    public var perPixelLighting: Bool;

    public function new() {
        this.perPixelLighting = true;
        this.maxLightsPerObject = 6;
        this.ambientLight = new h3d.Vector(0.5, 0.5, 0.5);
        this.ambientShader = new h3d.shader.AmbientLight();
        this.set_additiveLighting(true);
    }

    public function set_additiveLighting(b: Bool): Bool {
        var ambientShader2: hxsl.Shader = this.ambientShader;
        var var4: h3d.shader.AmbientLight = Std.downcast(ambientShader2, h3d.shader.AmbientLight);
        var4.constModified = true;
        var4.additive__ = b;
        return b;
    }

    public function initLights(ctx: h3d.scene.RenderContext): Void {
        var var45: h3d.scene.Light;
        var var46: Int;
        var var49: h3d.scene.Light;
        var var50: h3d.scene.Light;
        var var24: Int;
        var var51: h3d.scene.Light;
        var var53: Int;
        var var54: Int;
        var next2: h3d.scene.Light;
        var var55: Int;
        var var59: h3d.scene.Light;
        var next3: h3d.scene.Light;
        var next5: h3d.scene.Light;
        var next4: h3d.scene.Light;
        var dir: h3d.Vector;
        this.lightCount = 0;
        this.ctx = ctx;
        var l: h3d.scene.Light = ctx.lights;
        var prev: h3d.scene.Light = null;
        var frustum: h3d.col.Frustum = new h3d.col.Frustum(ctx.camera.m);
        var s: h3d.col.Sphere = new h3d.col.Sphere();
        while (l != null) {
            s.x = l.absPos._41;
            s.y = l.absPos._42;
            s.z = l.absPos._43;
            s.r = l.cullingDistance;
            if (!ctx.computingStatic && !frustum.hasSphere(s)) {
                if (prev == null) {
                    ctx.lights = l.next;
                } else {
                    prev.next = l.next;
                }
                l = l.next;
            } else {
                this.lightCount++;
                l.objectDistance = 0.0;
                prev = l;
                l = l.next;
            }
        }
        if (this.maxLightsPerObject >= this.lightCount) {
            var var44: h3d.scene.Light = ctx.lights;
            var sortLight2: ((h3d.scene.Light, h3d.scene.Light) -> Int) = this.sortLight;
            if (var44 == null) {
                var45 = null;
            } else {
                var46 = 1;
                while (true) {
                    var49 = var44;
                    var44 = null;
                    var50 = null;
                    var24 = 0;
                    while (var49 != null) {
                        var24++;
                        var51 = var49;
                        var53 = 0;
                        var54 = 0;
                        while (var54 < var46) {
                            var54++;
                            var53++;
                            next2 = var51.next;
                            var51 = next2;
                            if (next2 == null) {
                                break;
                            }
                        }
                        var55 = var46;
                        while (var53 > 0 || var55 > 0 && var51 != null) {
                            if (var53 == 0) {
                                var59 = var51;
                                next3 = var51.next;
                                var51 = var51.next;
                                var55--;
                            } else {
                                if (var55 != 0 && var51 != null && sortLight2(var49, var51) > 0) {
                                    var59 = var51;
                                    next5 = var51.next;
                                    var51 = var51.next;
                                    var55--;
                                } else {
                                    var59 = var49;
                                    next4 = var49.next;
                                    var49 = var49.next;
                                    var53--;
                                }
                            }
                            if (var50 != null) {
                                var50.next = var59;
                            } else {
                                var44 = var59;
                            }
                            var50 = var59;
                        }
                        var49 = var51;
                    }
                    var50.next = null;
                    if (var24 <= 1) {
                        break;
                    }
                    var46 *= 2;
                }
                var45 = var44;
            }
            ctx.lights = var45;
        }
        if (this.shadowLight == null || this.shadowLight.flags & 32 == 0) {
            l = ctx.lights;
            while (l != null) {
                dir = l.getShadowDirection();
                if (dir != null) {
                    this.shadowLight = l;
                    break;
                }
                l = l.next;
            }
        }
    }

    public function initGlobals(globals: hxsl.Globals): Void {
        globals.set("global.ambientLight", this.ambientLight);
        globals.set("global.perPixelLighting", this.perPixelLighting);
    }

    public function sortLight(l1: h3d.scene.Light, l2: h3d.scene.Light): Int {
        var p: Int = l1.priority - l2.priority;
        if (p != 0) {
            return -p;
        }
        return (l1.objectDistance < l2.objectDistance ? -1 : 1);
    }

    public function computeLight(obj: hxd.impl.Serializable.Object, shaders: hxsl.ShaderList): hxsl.ShaderList {
        var l: h3d.scene.Light;
        var var37: Float;
        var var43: Float;
        var var49: Float;
        var var58: Float;
        var var63: Float;
        var var68: Float;
        var var18: h3d.scene.Light;
        var var76: Int;
        var var78: h3d.scene.Light;
        var var79: h3d.scene.Light;
        var var24: Int;
        var var80: h3d.scene.Light;
        var var82: Int;
        var var83: Int;
        var next2: h3d.scene.Light;
        var var84: Int;
        var var88: h3d.scene.Light;
        var next3: h3d.scene.Light;
        var next5: h3d.scene.Light;
        var next4: h3d.scene.Light;
        if (this.maxLightsPerObject < this.lightCount) {
            l = this.ctx.lights;
            while (l != null) {
                if (obj.flags & 16 != 0) {
                    var37 = l.absPos._41 - this.ctx.camera.target.x;
                    var43 = l.absPos._42 - this.ctx.camera.target.y;
                    var49 = l.absPos._43 - this.ctx.camera.target.z;
                    l.objectDistance = var37 * var37 + var43 * var43 + var49 * var49;
                } else {
                    var58 = l.absPos._41 - obj.absPos._41;
                    var63 = l.absPos._42 - obj.absPos._42;
                    var68 = l.absPos._43 - obj.absPos._43;
                    l.objectDistance = var58 * var58 + var63 * var63 + var68 * var68;
                }
                l = l.next;
            }
            var var75: h3d.scene.Light = this.ctx.lights;
            var sortLight2: ((h3d.scene.Light, h3d.scene.Light) -> Int) = this.sortLight;
            if (var75 == null) {
                var18 = null;
            } else {
                var76 = 1;
                while (true) {
                    var78 = var75;
                    var75 = null;
                    var79 = null;
                    var24 = 0;
                    while (var78 != null) {
                        var24++;
                        var80 = var78;
                        var82 = 0;
                        var83 = 0;
                        while (var83 < var76) {
                            var83++;
                            var82++;
                            next2 = var80.next;
                            var80 = next2;
                            if (next2 == null) {
                                break;
                            }
                        }
                        var84 = var76;
                        while (var82 > 0 || var84 > 0 && var80 != null) {
                            if (var82 == 0) {
                                var88 = var80;
                                next3 = var80.next;
                                var80 = var80.next;
                                var84--;
                            } else {
                                if (var84 != 0 && var80 != null && sortLight2(var78, var80) > 0) {
                                    var88 = var80;
                                    next5 = var80.next;
                                    var80 = var80.next;
                                    var84--;
                                } else {
                                    var88 = var78;
                                    next4 = var78.next;
                                    var78 = var78.next;
                                    var82--;
                                }
                            }
                            if (var79 != null) {
                                var79.next = var88;
                            } else {
                                var75 = var88;
                            }
                            var79 = var88;
                        }
                        var78 = var80;
                    }
                    var79.next = null;
                    if (var24 <= 1) {
                        break;
                    }
                    var76 *= 2;
                }
                var18 = var75;
            }
            this.ctx.lights = var18;
        }
        shaders = this.ctx.allocShaderList(this.ambientShader, shaders);
        l = this.ctx.lights;
        var i: Int = 0;
        while (l != null) {
            var var100: Int = i;
            i++;
            if (var100 == this.maxLightsPerObject) {
                break;
            }
            var lShader: hxsl.Shader = l.shader;
            var allocShaderList2: hxsl.ShaderList = this.ctx.allocShaderList(l.shader, shaders);
            shaders = allocShaderList2;
            l = l.next;
        }
        return shaders;
    }
}
