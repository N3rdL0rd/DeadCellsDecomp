// This file has been completely decompiled.
package libs.heaps;

import libs.Delayer;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class Emitter {
    public var id: String;
    public var x: Float;
    public var y: Float;
    public var wid: Float;
    public var hei: Float;
    public var cd: Cooldown;
    public var delayer: Delayer;
    public var activeCond: (Void -> Bool);
    public var active: Bool;
    public var dt: Float;
    public var destroyed: Bool;
    public var tickS: Float;
    public var padding: Int;
    public var permanent: Bool;

    public function new(id: String, fps: Int) {
        this.permanent = true;
        this.tickS = 0.0;
        this.id = id;
        this.destroyed = false;
        this.x = this.y = 0.0;
        this.wid = this.hei = 0.0;
        this.padding = 0;
        if (this.active != true && !this.destroyed) {
            this.active = true;
            if (this.active) {
                this.onActivate();
            } else {
                this.onDeactivate();
            }
        }
        this.delayer = new Delayer(fps);
        this.cd = new Cooldown(fps);
    }

    public inline function get_top(): Float {
        return this.y;
    }

    public inline function get_bottom(): Float {
        return this.y + this.hei - 1.0;
    }

    public inline function get_left(): Float {
        return this.x;
    }

    public inline function get_right(): Float {
        return this.x + this.wid - 1.0;
    }

    public function setPosition(x: Float, y: Float, w: Null<Float>, h: Null<Float>): Void {
        this.x = x;
        this.y = y;
        if (w != null) {
            this.wid = cast(w, Float);
        }
        if (h != null) {
            this.hei = cast(h, Float);
        }
        if (h == null && w != null) {
            this.hei = cast(w, Float);
        }
    }

    public inline function setSize(w: Float, h: Float): Void {
        this.wid = w;
        this.hei = h;
    }

    public function setDurationS(t: Float): Void {
        var var40: CdInst;
        var cd2: Cooldown = this.cd;
        var cb: (Void -> Void) = null;
        var var24: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var var9: CdInst = cd2._getCdObject(767557632);
        if (var9 == null || !(var24 < var9.frames) || cb != null) {
            if (var24 <= 0.0) {
                if (var9 != null) {
                    cd2.cdList.remove(var9);
                    var9.frames = 0.0;
                    var9.cb = null;
                    cd2.fastCheck.remove(var9.k);
                }
            } else {
                cd2.fastCheck.set(767557632, true);
                if (var9 != null) {
                    var9.frames = var24;
                } else {
                    cd2.cdList.push(new CdInst(767557632, var24));
                }
            }
            if (cb != null) {
                if (var24 <= 0.0) {
                    cb();
                } else {
                    var40 = cd2._getCdObject(767557632);
                    if (var40 == null) {
                        throw 'cannot bind onComplete(${767557632}): cooldown ${767557632} isn\'t running';
                    }
                    var40.cb = cb;
                }
            }
        }
        this.permanent = false;
    }

    public function set_active(v: Bool): Bool {
        if (v == this.active || this.destroyed) {
            return this.active;
        }
        this.active = v;
        if (this.active) {
            this.onActivate();
        } else {
            this.onDeactivate();
        }
        return this.active;
    }

    public function dispose(): Void {
        if (this.destroyed) {
            return;
        }
        this.destroyed = true;
        this.cd.destroy();
        this.delayer.destroy();
        this.onDispose();
        this.activeCond = null;
        this.cd = null;
    }

    public function update(dt: Float): Void {
        var var36: Bool;
        var var40: Float;
        var var18: CdInst;
        var var59: CdInst;
        var var72: Bool;
        if (this.activeCond != null) {
            var activeCond2: Bool = this.activeCond();
            if (activeCond2 != this.active && !this.destroyed) {
                this.active = activeCond2;
                if (this.active) {
                    this.onActivate();
                } else {
                    this.onDeactivate();
                }
            }
        }
        if (!this.active || this.destroyed) {
            return;
        }
        this.dt = dt;
        this.cd.update(dt);
        this.delayer.update(dt);
        if (this.tickS > 0.0) {
            var cd2: Cooldown = this.cd;
            var var34: Float = this.tickS * this.cd.baseFps;
            if (cd2.fastCheck.exists(763363328)) {
                var36 = true;
            } else {
                var cb: (Void -> Void) = null;
                var40 = Math.ffloor(var34 * 1000.0) / 1000.0;
                var18 = cd2._getCdObject(763363328);
                if (var18 == null || !(var40 < var18.frames) || cb != null) {
                    if (var40 <= 0.0) {
                        if (var18 != null) {
                            cd2.cdList.remove(var18);
                            var18.frames = 0.0;
                            var18.cb = null;
                            cd2.fastCheck.remove(var18.k);
                        }
                    } else {
                        cd2.fastCheck.set(763363328, true);
                        if (var18 != null) {
                            var18.frames = var40;
                        } else {
                            cd2.cdList.push(new CdInst(763363328, var40));
                        }
                    }
                    if (cb != null) {
                        if (var40 <= 0.0) {
                            cb();
                        } else {
                            var59 = cd2._getCdObject(763363328);
                            if (var59 == null) {
                                throw 'cannot bind onComplete(${763363328}): cooldown ${763363328} isn\'t running';
                            }
                            var59.cb = cb;
                        }
                    }
                }
                var36 = false;
            }
            var72 = !var36;
        } else {
            var72 = true;
        }
        if (var72) {
            this.onUpdate();
        }
        if (!this.permanent && !this.cd.fastCheck.exists(767557632)) {
            this.dispose();
        }
    }

    public dynamic function onActivate(): Void {
    }
    public dynamic function onDeactivate(): Void {
    }

    public dynamic function onUpdate(): Void {
    }

    public dynamic function onDispose(): Void {
    }

}
