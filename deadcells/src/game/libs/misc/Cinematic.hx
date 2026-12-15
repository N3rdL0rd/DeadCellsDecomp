// This file has been completely decompiled.
package libs.misc;

class Cinematic {
    public var turbo: Bool;
    public var onAllComplete: (Void -> Void);
    public var queues: Array<Array<{ var f: (Void -> Void); var s: String; var t: Float; }>>;
    public var curQueue: Array<{ var f: (Void -> Void); var s: String; var t: Float; }>;
    public var persistSignals: haxe.ds.StringMap<Bool>;
    public var fps: Int;

    public function new(fps: Int) {
        this.fps = fps;
        this.turbo = false;
        this.queues = new Array();
        this.persistSignals = new haxe.ds.StringMap<Bool>();
    }

    public function destroy(): Void {
        this.queues = null;
        this.curQueue = null;
        this.onAllComplete = null;
    }

    public function signal(s: String): Void {
        if (this.queues == null) {
            return;
        }
        for (q in this.queues) {
            if (q.length > 0) {
                if (q[0].s != s) {
                    if (q[0].s != "") {
                        continue;
                    }
                }
                this.runEvent(q.splice(0, 1)[0]);
            }
        }
    }

    public function persistantSignal(s: String): Void {
        this.persistSignals.set(s, true);
        this.signal(s);
    }

    public function __addParallel(cb: (Void -> Void), t: Int, signal: String): Void {
        var queues2: Array<Dynamic> = this.queues;
        var var7: hl.NativeArray<{ var f: (Void -> Void); var s: String; var t: Float; }> = new hl.NativeArray<{ var f: (Void -> Void); var s: String; var t: Float; }>(1);
        var7[0] = cast { f: cb, t: this.fps * t / 1000.0, s: null };
        queues2.push(cast hl.types.ArrayObj.alloc(var7));
    }

    public function __add(cb: (Void -> Void), t: Int, signal: String): Void {
        this.curQueue.push(cast { f: cb, t: this.fps * t / 1000.0, s: signal });
    }

    public function __beginNewQueue(): Void {
        this.curQueue = ([] : Array<{ var f: (Void -> Void); var s: String; var t: Float; }>);
        this.queues.push(this.curQueue);
    }

    public function runEvent(e: { var f: (Void -> Void); var s: String; var t: Float; }): Void {
        if (e.s != null) {
            this.persistSignals.remove(e.s);
        }
        e.f();
    }

    public function skip(): Void {
        this.turbo = true;
        while (this.queues.length > 0) {
            this.update(1.0);
        }
        this.turbo = false;
    }

    public function update(dt: Float): Void {
        var q: Array<{ var f: (Void -> Void); var s: String; var t: Float; }>;
        var i: Int = 0;
        while (i < this.queues.length) {
            q = cast this.queues[i];
            if (q.length > 0) {
                var var10: { var f: (Void -> Void); var s: String; var t: Float; } = q[0];
                var10.t -= dt;
                while (q.length > 0) {
                    if (!(0.0 >= q[0].t)) {
                        break;
                    }
                    if (!this.turbo && q[0].s != null) {
                        if (!cast(this.persistSignals.get(q[0].s), Bool)) {
                            break;
                        }
                    }
                    this.runEvent(q.splice(0, 1)[0]);
                }
            }
            if (q.length == 0) {
                this.queues.splice(i, 1);
                if (this.queues.length == 0 && this.onAllComplete != null) {
                    this.onAllComplete();
                }
            } else {
                i++;
            }
        }
        if (this.curQueue != null && this.curQueue.length == 0) {
            this.curQueue = null;
        }
    }
}
