// This file has been completely decompiled.
package libs;

import libs.Cooldown;
import libs.Delayer;
import libs.misc.Tweenie;

class Process {
    public static var CUSTOM_STAGE_WIDTH: Int = -1;
    public static var CUSTOM_STAGE_HEIGHT: Int = -1;
    public static var UNIQ_ID: Int = 0;
    public static var ROOTS: Array<Process> = [];

    public var rendering: Bool;
    public var uniqId: Int;
    public var ftime: Float;
    public var paused: Bool;
    public var destroyed: Bool;
    public var speedMod: Float;
    public var parent: Process;
    public var tmod: Float;
    public var name: String;
    public var children: Array<Process>;
    public var delayer: Delayer;
    public var cd: Cooldown;
    public var tw: Tweenie;
    public var root: h2d.Layers;

    public function new(parent: Process) {
        this.init();
        if (parent == null) {
            Process.ROOTS.push(this);
        } else {
            parent.addChild(this);
        }
    }

    public static function updateAll(tmod: Float, rendering: Null<Bool> = true): Void {
        var p: Process = null;
        for (p_it in Process.ROOTS) {
            p = p_it;
            Process._update(p, tmod, rendering);
        }
        for (p in Process.ROOTS) {
            if (!p.paused && !p.destroyed) {
                p.postUpdate();
                if (!p.destroyed) {
                    for (var13 in p.children) {
                        if (!var13.paused && !var13.destroyed) {
                            var13.postUpdate();
                            if (!var13.destroyed) {
                                for (var16 in (cast var13.children : Array<Process>)) {
                                    Process._postUpdate(var16);
                                }
                            }
                        }
                    }
                }
            }
        }
        Process._checkDestroyeds(Process.ROOTS);
    }

    public static function resizeAll(): Void {
        for (p in Process.ROOTS) {
            if (!p.destroyed) {
                p.onResize();
                for (var11 in p.children) {
                    if (!var11.destroyed) {
                        var11.onResize();
                        for (var14 in (cast var11.children : Array<Process>)) {
                            Process._resize(var14);
                        }
                    }
                }
            }
        }
    }

    public static function _resize(p: Process): Void {
        if (!p.destroyed) {
            p.onResize();
            for (p2 in p.children) {
                Process._resize(p2);
            }
        }
    }

    public static function _update(p: Process, tmod: Float, rendering: Null<Bool> = true): Void {
        if (p.paused || p.destroyed) {
            return;
        }
        var var7: Float = tmod * p.speedMod;
        tmod = var7;
        p.rendering = cast(rendering, Bool);
        p.tmod = var7;
        p.ftime += tmod;
        p.delayer.update(tmod);
        p.cd.update(tmod);
        p.tw.update(tmod);
        if (!p.paused && !p.destroyed) {
            p.update();
            if (p.onUpdateCb != null) {
                p.onUpdateCb();
            }
        }
        if (!p.paused && !p.destroyed) {
            for (p2 in p.children) {
                Process._update(p2, tmod, rendering);
            }
        }
    }

    public static function _postUpdate(p: Process): Void {
        if (p.paused || p.destroyed) {
            return;
        }
        p.postUpdate();
        if (!p.destroyed) {
            for (c in p.children) {
                Process._postUpdate(c);
            }
        }
    }

    public static function _checkDestroyeds(plist: Array<Process>): Void {
        var i: Int = 0;
        while (i < plist.length) {
            var p: Process;
            p = plist[i];
            if (p.destroyed) {
                Process._dispose(p);
            } else {
                Process._checkDestroyeds(p.children);
                i++;
            }
        }
    }

    public static function _dispose(p: Process): Void {
        for (p2 in p.children) {
            p2.destroyed = true;
        }
        Process._checkDestroyeds(p.children);
        p.delayer.destroy();
        p.cd.destroy();
        p.tw.destroy();
        if (p.parent != null) {
            p.parent.children.remove(p);
        } else {
            Process.ROOTS.remove(p);
        }
        if (p.root != null) {
            var pRoot: h2d.Layers = p.root;
            if (pRoot != null && pRoot.parent != null) {
                pRoot.parent.removeChild(pRoot);
            }
        }
        p.onDispose();
        if (p.onDisposeCb != null) {
            p.onDisposeCb();
        }
        p.parent = null;
        p.children = null;
        p.delayer = null;
        p.cd = null;
        p.tw = null;
        p.root = null;
    }

    public function init(): Void {
        this.name = "process";
        this.uniqId = Process.UNIQ_ID++;
        this.children = ([] : Array<Process>);
        this.paused = false;
        this.destroyed = false;
        this.ftime = 0.0;
        this.tmod = 1.0;
        this.speedMod = 1.0;
        this.delayer = new Delayer(this.getDefaultFrameRate());
        this.cd = new Cooldown(this.getDefaultFrameRate());
        this.tw = new Tweenie(this.getDefaultFrameRate());
    }

    public function createRoot(ctx: h2d.Object<Dynamic>): Void {
        if (this.root != null) {
            throw Std.string(this) + ": root already created!";
        }
        if (ctx == null) {
            if (this.parent == null || this.parent.root == null) {
                throw Std.string(this) + ": context required";
            }
            ctx = this.parent.root;
        }
        this.root = new h2d.Layers(ctx);
    }

    public function createRootInLayers(ctx: h2d.Layers, plan: Int): Void {
        if (this.root != null) {
            throw Std.string(this) + ": root already exists";
        }
        this.root = new h2d.Layers(null);
        ctx.addChildAt(this.root, plan);
    }

    public function update(): Void {
    }

    public function postUpdate(): Void {
    }

    public function onResize(): Void {
    }

    public function onDispose(): Void {
    }

    public function toString(): String {
        return this.name + ":" + this.uniqId;
    }

    public function secToFrames(v: Float): Float {
        return v * this.getDefaultFrameRate();
    }

    public function framesToSec(v: Float): Float {
        return v / this.getDefaultFrameRate();
    }

    public function getDefaultFrameRate(): Float {
        return hxd.Timer.wantedFPS;
    }

    public function pause(): Void {
        this.paused = true;
    }

    public function resume(): Void {
        this.paused = false;
    }

    public function destroy(): Void {
        this.destroyed = true;
    }

    public function addChild(p: Process): Void {
        if (p.parent == null) {
            Process.ROOTS.remove(p);
        } else {
            p.parent.children.remove(p);
        }
        p.parent = this;
        this.children.push(p);
    }

    public function createChildProcess(onUpdate: ((Process) -> Void), onDispose: ((Process) -> Void), runUpdateImmediatly: Null<Bool> = false): Process {
        var p: Process = new Process(this);
        p.name = "childProcess";
        if (onUpdate != null) {
            p.onUpdateCb = () -> onUpdate(p);
        }
        if (onDispose != null) {
            p.onDisposeCb = () -> onDispose(p);
        }
        if (cast(runUpdateImmediatly, Bool)) {
            Process._update(p, 1.0, null);
        }
        return p;
    }

    public function disposeImmediately(): Void {
        Process._dispose(this);
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }

    public dynamic function onUpdateCb(): Void {
    }
    public dynamic function onDisposeCb(): Void {
    }

}
