package h3d.scene;

class Scene extends hxd.impl.Serializable.Object implements hxd.InteractiveScene {
    public var camera: h3d.Camera;
    public var lightSystem: h3d.scene.LightSystem;
    public var renderer: h3d.scene.Renderer;
    public var ctx: h3d.scene.RenderContext;
    public var interactives: Array<h3d.scene.Interactive>;
    public var events: hxd.SceneEvents;
    public var hitInteractives: Array<h3d.scene.Interactive>;
    public var eventListeners: Array<((hxd.Event) -> Void)>;
    public var window: hxd.Window;

    public function new() {
        super(null);
        this.window = hxd.Window.getInstance();
        this.eventListeners = ([] : Array<((hxd.Event) -> Void)>);
        this.hitInteractives = ([] : Array<h3d.scene.Interactive>);
        this.interactives = ([] : Array<h3d.scene.Interactive>);
        this.camera = new h3d.Camera();
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        if (engine != null) {
            this.camera.screenRatio = engine.width / engine.height;
        }
        this.ctx = new h3d.scene.RenderContext();
        this.set_renderer(h3d.mat.MaterialSetup.current.createRenderer());
        this.lightSystem = h3d.mat.MaterialSetup.current.createLightSystem();
    }

    public function setEvents(events: hxd.SceneEvents): Void {
        this.events = events;
    }

    public function dispatchListeners(event: hxd.Event): Void {
        for (l in this.eventListeners) {
            l(event);
            if (!event.propagate) {
                break;
            }
        }
    }

    public function set_renderer(r: h3d.scene.Renderer): h3d.scene.Renderer {
        this.renderer = r;
        if (r != null) {
            r.ctx = this.ctx;
        }
        return r;
    }

    public function sortHitPointByCameraDistance(i1: h3d.scene.Interactive, i2: h3d.scene.Interactive): Int {
        var z1: Float = i1.hitPoint.w;
        return (i2.hitPoint.w < z1 ? -1 : 1);
    }

    public function dispatchEvent(event: hxd.Event, to: CrashlinkStructs.Rec281): Void {
        var i: h3d.scene.Interactive = (cast to : h3d.scene.Interactive);
        i.handleEvent(event);
    }

    public function isInteractiveVisible(i: CrashlinkStructs.Rec281): Bool {
        var o: hxd.impl.Serializable.Object = (cast i : hxd.impl.Serializable.Object);
        while (o != null) {
            var oFlags: Int = o.flags;
            if (o.flags & 2 == 0) {
                return false;
            }
            o = o.parent;
        }
        return true;
    }

    public function handleEvent(event: hxd.Event, last: CrashlinkStructs.Rec281): h3d.scene.Interactive {
        var i: h3d.scene.Interactive;
        var p: hxd.impl.Serializable.Object;
        var minv: h3d.Matrix;
        var rPx: Float;
        var rPy2: Float;
        var rPz2: Float;
        var var96: Float;
        var var106: Float;
        var var116: Float;
        var rLx2: Float;
        var rLy2: Float;
        var rLz2: Float;
        var var126: Float;
        var var133: Float;
        var var140: Float;
        var hit: Float;
        var var147: Float;
        var var151: Float;
        var var155: Float;
        var m: h3d.Matrix;
        var wfactor: Float;
        var rPx3: Float;
        var rPy3: Float;
        var rPz3: Float;
        var var194: Float;
        var var205: Float;
        var var216: Float;
        var rLx3: Float;
        var rLy3: Float;
        var rLz3: Float;
        var var228: Float;
        var var236: Float;
        var var243: Float;
        var var250: Float;
        var var254: Float;
        var var258: Float;
        var iHitPoint: h3d.Vector;
        var x2: Float;
        var y2: Float;
        var z2: Float;
        var w2: Float;
        var iAbsPos: h3d.Matrix;
        var var270: Float;
        var var271: Float;
        var var272: Float;
        var var274: Float;
        var var275: Float;
        var var277: Float;
        var var278: Float;
        var var280: Float;
        var var281: Float;
        var var282: Float;
        var var283: Float;
        var var285: Float;
        var var286: Float;
        var var288: Float;
        var var289: Float;
        var var291: Float;
        var var292: Float;
        var var293: Float;
        var var294: Float;
        var var296: Float;
        var var297: Float;
        var var299: Float;
        var var300: Float;
        var var302: Float;
        var var303: Float;
        var var304: Float;
        var var305: Float;
        var cameraM: h3d.Matrix;
        var var308: Float;
        var var309: Float;
        var var310: Float;
        var var312: Float;
        var var313: Float;
        var var315: Float;
        var var316: Float;
        var var319: Float;
        var var320: Float;
        var var321: Float;
        var var323: Float;
        var var324: Float;
        var var326: Float;
        var var327: Float;
        var var330: Float;
        var var331: Float;
        var var332: Float;
        var var334: Float;
        var var335: Float;
        var var337: Float;
        var var338: Float;
        var var340: Float;
        var var342: Float;
        var var343: Float;
        var var344: Float;
        var var346: Float;
        var var347: Float;
        var var349: Float;
        var var350: Float;
        var hitInteractives2: Array<h3d.scene.Interactive>;
        var sortHitPointByCameraDistance2: ((h3d.scene.Interactive, h3d.scene.Interactive) -> Int);
        var var57: ((Dynamic, Dynamic) -> Int);
        if (this.interactives.length == 0) {
            return null;
        }
        if (this.hitInteractives.length == 0) {
            var screenX: Float = (event.relX / this.window.get_width() - 0.5) * 2.0;
            var screenY: Float = -(event.relY / this.window.get_height() - 0.5) * 2.0;
            var p0: h3d.Vector = this.camera.unproject(screenX, screenY, 0.0);
            var p1: h3d.Vector = this.camera.unproject(screenX, screenY, 1.0);
            var p0X: Float = p0.x;
            var p0Y: Float = p0.y;
            var p0Z: Float = p0.z;
            var p1X: Float = p1.x;
            var p1Y: Float = p1.y;
            var p1Z: Float = p1.z;
            var ray: h3d.col.Ray = new h3d.col.Ray();
            ray.px = p0X;
            ray.py = p0Y;
            ray.pz = p0Z;
            ray.lx = p1X - p0X;
            ray.ly = p1Y - p0Y;
            ray.lz = p1Z - p0Z;
            ray.normalize();
            var r: h3d.col.Ray = ray;
            var rPx2: Float = r.px;
            var rPy: Float = r.py;
            var rPz: Float = r.pz;
            var rLx: Float = r.lx;
            var rLy: Float = r.ly;
            var rLz: Float = r.lz;
            var priority: Int = -2147483648;
            var i: h3d.scene.Interactive = null;
            for (i_it in this.interactives) {
                i = i_it;
                if (i.priority < priority) {
                    continue;
                }
                p = i;
                while (p != null) {
                    if (p.flags & 2 == 0) {
                        break;
                    }
                    p = p.parent;
                }
                if (p != null) {
                    continue;
                }
                minv = i.getInvPos();
                rPx = r.px;
                rPy2 = r.py;
                rPz2 = r.pz;
                var96 = rPx * minv._11 + rPy2 * minv._21 + rPz2 * minv._31 + 1.0 * minv._41;
                var106 = rPx * minv._12 + rPy2 * minv._22 + rPz2 * minv._32 + 1.0 * minv._42;
                var116 = rPx * minv._13 + rPy2 * minv._23 + rPz2 * minv._33 + 1.0 * minv._43;
                r.px = var96;
                r.py = var106;
                r.pz = var116;
                rLx2 = r.lx;
                rLy2 = r.ly;
                rLz2 = r.lz;
                var126 = rLx2 * minv._11 + rLy2 * minv._21 + rLz2 * minv._31;
                var133 = rLx2 * minv._12 + rLy2 * minv._22 + rLz2 * minv._32;
                var140 = rLx2 * minv._13 + rLy2 * minv._23 + rLz2 * minv._33;
                r.lx = var126;
                r.ly = var133;
                r.lz = var140;
                r.normalize();
                if (r.lx != r.lx) {
                    r.px = rPx2;
                    r.py = rPy;
                    r.pz = rPz;
                    r.lx = rLx;
                    r.ly = rLy;
                    r.lz = rLz;
                } else {
                    hit = i.shape.rayIntersection(r, i.bestMatch);
                    if (hit < 0.0) {
                        r.px = rPx2;
                        r.py = rPy;
                        r.pz = rPz;
                        r.lx = rLx;
                        r.ly = rLy;
                        r.lz = rLz;
                    } else {
                        var147 = r.px + hit * r.lx;
                        var151 = r.py + hit * r.ly;
                        var155 = r.pz + hit * r.lz;
                        r.px = rPx2;
                        r.py = rPy;
                        r.pz = rPz;
                        r.lx = rLx;
                        r.ly = rLy;
                        r.lz = rLz;
                        i.hitPoint.x = var147;
                        i.hitPoint.y = var151;
                        i.hitPoint.z = var155;
                        if (priority < i.priority) {
                            while (this.hitInteractives.length > 0) {
                                this.hitInteractives.pop();
                            }
                            priority = i.priority;
                        }
                        this.hitInteractives.push(i);
                    }
                }
            }
            if (this.hitInteractives.length == 0) {
                return null;
            }
            if (this.hitInteractives.length > 1) {
                for (i in this.hitInteractives) {
                    m = i.invPos;
                    wfactor = 0.0;
                    if (i.preciseShape != null) {
                        rPx3 = r.px;
                        rPy3 = r.py;
                        rPz3 = r.pz;
                        var194 = rPx3 * m._11 + rPy3 * m._21 + rPz3 * m._31 + 1.0 * m._41;
                        var205 = rPx3 * m._12 + rPy3 * m._22 + rPz3 * m._32 + 1.0 * m._42;
                        var216 = rPx3 * m._13 + rPy3 * m._23 + rPz3 * m._33 + 1.0 * m._43;
                        r.px = var194;
                        r.py = var205;
                        r.pz = var216;
                        rLx3 = r.lx;
                        rLy3 = r.ly;
                        rLz3 = r.lz;
                        var228 = rLx3 * m._11 + rLy3 * m._21 + rLz3 * m._31;
                        var236 = rLx3 * m._12 + rLy3 * m._22 + rLz3 * m._32;
                        var243 = rLx3 * m._13 + rLy3 * m._23 + rLz3 * m._33;
                        r.lx = var228;
                        r.ly = var236;
                        r.lz = var243;
                        r.normalize();
                        hit = i.preciseShape.rayIntersection(r, i.bestMatch);
                        if (hit > 0.0) {
                            var250 = r.px + hit * r.lx;
                            var254 = r.py + hit * r.ly;
                            var258 = r.pz + hit * r.lz;
                            i.hitPoint.x = var250;
                            i.hitPoint.y = var254;
                            i.hitPoint.z = var258;
                        } else {
                            wfactor = 1.0;
                        }
                        r.px = rPx2;
                        r.py = rPy;
                        r.pz = rPz;
                        r.lx = rLx;
                        r.ly = rLy;
                        r.lz = rLz;
                    }
                    iHitPoint = i.hitPoint;
                    x2 = iHitPoint.x;
                    y2 = iHitPoint.y;
                    z2 = iHitPoint.z;
                    w2 = iHitPoint.w;
                    iAbsPos = i.absPos;
                    var270 = iAbsPos._11;
                    var271 = x2 * iAbsPos._11;
                    var272 = iAbsPos._21;
                    var274 = var271 + y2 * iAbsPos._21;
                    var275 = iAbsPos._31;
                    var277 = var274 + z2 * iAbsPos._31;
                    var278 = iAbsPos._41;
                    var280 = var277 + 1.0 * iAbsPos._41;
                    var281 = iAbsPos._12;
                    var282 = x2 * iAbsPos._12;
                    var283 = iAbsPos._22;
                    var285 = var282 + y2 * iAbsPos._22;
                    var286 = iAbsPos._32;
                    var288 = var285 + z2 * iAbsPos._32;
                    var289 = iAbsPos._42;
                    var291 = var288 + 1.0 * iAbsPos._42;
                    var292 = iAbsPos._13;
                    var293 = x2 * iAbsPos._13;
                    var294 = iAbsPos._23;
                    var296 = var293 + y2 * iAbsPos._23;
                    var297 = iAbsPos._33;
                    var299 = var296 + z2 * iAbsPos._33;
                    var300 = iAbsPos._43;
                    var302 = var299 + 1.0 * iAbsPos._43;
                    var303 = var280;
                    var304 = var291;
                    var305 = var302;
                    cameraM = this.camera.m;
                    var308 = cameraM._11;
                    var309 = var280 * cameraM._11;
                    var310 = cameraM._21;
                    var312 = var309 + var291 * cameraM._21;
                    var313 = cameraM._31;
                    var315 = var312 + var302 * cameraM._31;
                    var316 = cameraM._41;
                    var315 + 1.0 * cameraM._41;
                    var319 = cameraM._12;
                    var320 = var280 * cameraM._12;
                    var321 = cameraM._22;
                    var323 = var320 + var291 * cameraM._22;
                    var324 = cameraM._32;
                    var326 = var323 + var302 * cameraM._32;
                    var327 = cameraM._42;
                    var326 + 1.0 * cameraM._42;
                    var330 = cameraM._13;
                    var331 = var280 * cameraM._13;
                    var332 = cameraM._23;
                    var334 = var331 + var291 * cameraM._23;
                    var335 = cameraM._33;
                    var337 = var334 + var302 * cameraM._33;
                    var338 = cameraM._43;
                    var340 = var337 + 1.0 * cameraM._43;
                    var342 = cameraM._14;
                    var343 = var280 * cameraM._14;
                    var344 = cameraM._24;
                    var346 = var343 + var291 * cameraM._24;
                    var347 = cameraM._34;
                    var349 = var346 + var302 * cameraM._34;
                    var350 = cameraM._44;
                    i.hitPoint.w = var340 * (1.0 / (var349 + 1.0 * cameraM._44)) + wfactor;
                }
                hitInteractives2 = cast this.hitInteractives;
                sortHitPointByCameraDistance2 = this.sortHitPointByCameraDistance;
                var57 = sortHitPointByCameraDistance2;
                hitInteractives2.sort(var57);
            }
            this.hitInteractives.unshift(null);
        }
        while (this.hitInteractives.length > 0) {
            i = this.hitInteractives.pop();
            if (i == null) {
                return null;
            }
            event.relX = i.hitPoint.x;
            event.relY = i.hitPoint.y;
            event.relZ = i.hitPoint.z;
            i.handleEvent(event);
            if (event.cancel) {
                event.cancel = false;
                event.propagate = false;
            } else {
                if (!event.propagate) {
                    this.hitInteractives = ([] : Array<h3d.scene.Interactive>);
                }
                return i;
            }
        }
        return null;
    }

    public function addEventTarget(i: h3d.scene.Interactive): Void {
        this.interactives.push(i);
    }

    public function removeEventTarget(i: h3d.scene.Interactive): Void {
        if (this.interactives.remove(i) && this.events != null) {
            this.events.onRemove(i);
        }
    }

    public function setElapsedTime(elapsedTime: Float): Void {
        this.ctx.elapsedTime = elapsedTime;
    }

    public function render(engine: h3d.Engine): Void {
        var var16: h3d.pass.Object;
        var var59: h3d.pass.Object;
        var var60: h3d.pass.Object;
        var var21: Int;
        var var61: h3d.pass.Object;
        var var63: Int;
        var var64: Int;
        var next2: h3d.pass.Object;
        var var65: Int;
        var var69: h3d.pass.Object;
        var next3: h3d.pass.Object;
        var next5: h3d.pass.Object;
        var next4: h3d.pass.Object;
        if (this.flags & 32 == 0) {
            super.onAdd();
        }
        var t: h3d.mat.Texture = engine.getCurrentTarget();
        if (t == null) {
            this.camera.screenRatio = engine.width / engine.height;
        } else {
            this.camera.screenRatio = t.width / t.height;
        }
        this.camera.update();
        if (this.camera.rightHanded) {
            engine.driver.setRenderFlag(h3d.impl.RenderFlag.CameraHandness, 1);
        }
        this.ctx.camera = this.camera;
        this.ctx.engine = engine;
        this.ctx.scene = this;
        this.ctx.start();
        this.renderer.start();
        super.syncRec(this.ctx);
        super.emitRec(this.ctx);
        var var15: h3d.pass.Object = this.ctx.passes;
        if (var15 == null) {
            var16 = null;
        } else {
            var var56: Int = 1;
            while (true) {
                var59 = var15;
                var15 = null;
                var60 = null;
                var21 = 0;
                while (var59 != null) {
                    var21++;
                    var61 = var59;
                    var63 = 0;
                    var64 = 0;
                    while (var64 < var56) {
                        var64++;
                        var63++;
                        next2 = var61.next;
                        var61 = next2;
                        if (next2 == null) {
                            break;
                        }
                    }
                    var65 = var56;
                    while (var63 > 0 || var65 > 0 && var61 != null) {
                        if (var63 == 0) {
                            var69 = var61;
                            next3 = var61.next;
                            var61 = var61.next;
                            var65--;
                        } else {
                            if (var65 != 0 && var61 != null && var59.pass.passId - var61.pass.passId > 0) {
                                var69 = var61;
                                next5 = var61.next;
                                var61 = var61.next;
                                var65--;
                            } else {
                                var69 = var59;
                                next4 = var59.next;
                                var59 = var59.next;
                                var63--;
                            }
                        }
                        if (var60 != null) {
                            var60.next = var69;
                        } else {
                            var15 = var69;
                        }
                        var60 = var69;
                    }
                    var59 = var61;
                }
                var60.next = null;
                if (var21 <= 1) {
                    break;
                }
                var56 *= 2;
            }
            var16 = var15;
        }
        this.ctx.passes = var16;
        var curPass: h3d.pass.Object = this.ctx.passes;
        var passes: Array<h3d.scene.Renderer.PassObjects> = ([] : Array<h3d.scene.Renderer.PassObjects>);
        while (curPass != null) {
            var curPassPass: hxd.impl.Serializable.Pass = curPass.pass;
            var passId: Int = curPass.pass.passId;
            var p: h3d.pass.Object = curPass;
            var prev: h3d.pass.Object = null;
            while (p != null) {
                if (p.pass.passId != passId) {
                    break;
                }
                prev = p;
                p = p.next;
            }
            prev.next = null;
            var curPassPass2: hxd.impl.Serializable.Pass = curPass.pass;
            var passName: String = curPass.pass.name;
            var passObjects: h3d.scene.Renderer.PassObjects = new h3d.scene.Renderer.PassObjects(passName, curPass);
            passes.push(passObjects);
            curPass = p;
        }
        this.ctx.lightSystem = this.lightSystem;
        this.lightSystem.initLights(this.ctx);
        this.renderer.process(passes);
        if (this.camera.rightHanded) {
            engine.driver.setRenderFlag(h3d.impl.RenderFlag.CameraHandness, 0);
        }
        this.ctx.done();
        this.ctx.scene = null;
        this.ctx.camera = null;
        this.ctx.engine = null;
    }
}
