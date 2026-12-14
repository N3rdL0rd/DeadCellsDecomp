// This file has been completely decompiled.
package libs;

class Delayer {
    public var delays: Array<Task>;
    public var now: Float;
    public var fps: Float;

    public function new(fps: Float) {
        this.now = 0.0;
        this.fps = fps;
        this.delays = new Array();
    }

    public function destroy(): Void {
        this.delays = null;
    }

    public function cancelEverything(): Void {
        this.delays = ([] : Array<Task>);
    }

    public function hasId(id: String): Bool {
        for (e in this.delays) {
            if (e.id == id) {
                return true;
            }
        }
        return false;
    }

    public function cancelById(id: String): Void {
        var var7: Task;
        var i: Int = 0;
        while (i < this.delays.length) {
            var7 = this.delays[i];
            if (var7.id == id) {
                this.delays.splice(i, 1);
            } else {
                i++;
            }
        }
    }

    public function cmp(a: Task, b: Task): Int {
        if (a.t < b.t) {
            return -1;
        }
        return (b.t < a.t ? 1 : 0);
    }

    public function addMs(id: String, cb: (Void -> Void), ms: Float): Void {
        var var13: ((Dynamic, Dynamic) -> Int);
        this.delays.push(new Task(id, this.now + ms / 1000.0 * this.fps, cb));
        var delays2: Array<Task> = this.delays;
        var cmp2: ((Task, Task) -> Int) = this.cmp;
        var13 = cmp2;
        haxe.ds.ArraySort.sort(delays2, var13);
    }

    public function addS(id: String, cb: (Void -> Void), sec: Float): Void {
        var var13: ((Dynamic, Dynamic) -> Int);
        this.delays.push(new Task(id, this.now + sec * this.fps, cb));
        var delays2: Array<Task> = this.delays;
        var cmp2: ((Task, Task) -> Int) = this.cmp;
        var13 = cmp2;
        haxe.ds.ArraySort.sort(delays2, var13);
    }

    public function addF(id: String, cb: (Void -> Void), frames: Float): Void {
        var var11: ((Dynamic, Dynamic) -> Int);
        this.delays.push(new Task(id, this.now + frames, cb));
        var delays2: Array<Task> = this.delays;
        var cmp2: ((Task, Task) -> Int) = this.cmp;
        var11 = cmp2;
        haxe.ds.ArraySort.sort(delays2, var11);
    }

    public function getNextDelayF(id: String): Float {
        var nextDelay: Task = null;
        if (id == null && this.delays != null) {
            nextDelay = this.delays[0];
        } else {
            if (this.delays != null) {
                for (delay in this.delays) {
                    if (delay.id == id) {
                        nextDelay = delay;
                        break;
                    }
                }
            }
        }
        if (nextDelay != null) {
            return nextDelay.t - this.now;
        }
        return -1.0;
    }

    public function modifyDelayF(id: String, addF: Float): Void {
        var var13: ((Dynamic, Dynamic) -> Int);
        for (delay in this.delays) {
            delay.t += addF;
        }
        var delays2: Array<Task> = this.delays;
        var cmp2: ((Task, Task) -> Int) = this.cmp;
        var13 = cmp2;
        haxe.ds.ArraySort.sort(delays2, var13);
    }

    public function update(dt: Float): Void {
        while (this.delays.length > 0) {
            if (!(this.now >= this.delays[0].t)) {
                break;
            }
            var d: Task = this.delays.shift();
            d.cb();
            d.cb = null;
        }
        this.now += dt;
    }
}

@:native("libs._Delayer.Task")
class Task {
    public var t: Float;
    public var id: String;
    public var cb: (Void -> Void);

    public function new(id: String, t: Float, cb: (Void -> Void)) {
        this.t = t;
        this.cb = cb;
        this.id = id;
    }
}
