// This file has been completely decompiled.
package libs.misc;

import libs.misc.TType;

class Tweenie {
    public static var DEFAULT_DURATION: Float = 1000.0;

    public var tlist: Array<Tween>;
    public var baseFps: Float;

    public function new(fps: Float) {
        this.baseFps = fps;
        this.tlist = new Array();
    }

    public function terminate_(getter: (Void -> Float), setter: ((Float) -> Void), withCallbacks: Bool): Void {
        if (this.tlist == null) {
            return;
        }
        var v: Float = getter();
        for (t in this.tlist) {
            if (t.done) {
                continue;
            }
            var old: Float;
            old = t.getter();
            t.setter(old + 1.0);
            if (getter() != v) {
                t.setter(old);
                if (withCallbacks) {
                    t.ln = 1.0;
                    t.complete(false);
                } else {
                    t.endWithoutCallbacks();
                }
            } else {
                t.setter(old);
            }
        }
    }

    public function create_(getter: (Void -> Float), setter: ((Float) -> Void), from: Null<Float>, to: Float, tp: TType, duration_ms: Null<Float>, allowDuplicates: Bool = false): Tween {
        if (duration_ms == null) {
            duration_ms = Tweenie.DEFAULT_DURATION;
        }
        if (!allowDuplicates) {
            this.terminate_(getter, setter, false);
        }
        var t: Tween = new Tween(this);
        t.getter = getter;
        t.setter = setter;
        var getter2: Float = (from == null ? getter() : cast(from, Float));
        t.from = getter2;
        t.speed = 1.0 / (cast(duration_ms, Float) * this.baseFps / 1000.0);
        t.to = to;
        if (tp != null) {
            t.set_type(tp);
        }
        if (from != null) {
            setter(cast(from, Float));
        }
        this.tlist.push(t);
        return t;
    }

    public function destroy(): Void {
        this.tlist = null;
    }

    public function completeAll(): Void {
        for (t in this.tlist) {
            t.ln = 1.0;
        }
        this.update();
    }

    public function update(dt: Float = 1.0): Void {
        for (t in this.tlist) {
            if (t.internalUpdate(dt)) {
                this.tlist.remove(t);
            }
        }
    }

    public static inline function inlineL357(v0: Tweenie, v1: (Void -> Float), v2: ((Float) -> Void), v3: Null<Float>, v4: Float, v5: Null<Float>): Tween {
        return v0.create_(v1, v2, v3, v4, null, v5);
    }

    public static inline function inlineL288(v0: Tweenie, v1: (Void -> Float), v2: ((Float) -> Void)): Void {
        return v0.terminate_(v1, v2, false);
    }

    public static inline function inlineL395(v0: Tweenie, v1: (Void -> Float), v2: ((Float) -> Void), v3: Null<Float>, v4: Float): Tween {
        return v0.create_(v1, v2, v3, v4, null, cast 1000);
    }
}

class Tween {
    public var tw: Tweenie;
    public var done: Bool;
    public var paused: Bool;
    public var getter: (Void -> Float);
    public var setter: ((Float) -> Void);
    public var n: Float;
    public var ln: Float;
    public var speed: Float;
    public var from: Float;
    public var to: Float;
    public var type: TType;
    public var plays: Int;
    public var backAndForth: Bool;
    public var pixelSnap: Bool;
    public var delay: Int;

    public function new(tw: Tweenie) {
        this.tw = tw;
        this.paused = false;
        this.done = false;
        this.n = this.ln = 0.0;
        this.delay = 0;
        this.speed = 1.0;
        this.set_type(TType.TEase);
        this.plays = 1;
        this.pixelSnap = false;
    }

    public function set_type(t: TType): TType {
        this.type = t;
        var interpolate: ((Float) -> Float);
        switch (this.type) {
            case TLinear: interpolate = (step) -> step;
            case TLoop: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.33 + 3.0 * (step * step) * (1.0 - step) * 1.33 + step * step * step * 0.0; };
            case TLoopEaseIn: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 2.25 + step * step * step * 0.0; };
            case TLoopEaseOut: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.25 + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step * 0.0; };
            case TEase: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) + step * step * step; };
            case TEaseIn: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 0.5 + step * step * step; };
            case TEaseOut: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.5 + 3.0 * (step * step) * (1.0 - step) + step * step * step; };
            case TBurn: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step; };
            case TBurnIn: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) + 3.0 * (step * step) * (1.0 - step) + step * step * step; };
            case TBurnOut: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.0 + 3.0 * (step * step) * (1.0 - step) * 0.0 + step * step * step; };
            case TZigZag: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.5 + 3.0 * (step * step) * (1.0 - step) * -1.5 + step * step * step; };
            case TRand: interpolate = (step) -> step;
            case TShake: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.5 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.22 + 3.0 * (step * step) * (1.0 - step) * 1.25 + step * step * step * 0.0; };
            case TShakeBoth: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.5 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 1.22 + 3.0 * (step * step) * (1.0 - step) * 1.25 + step * step * step * 0.0; };
            case TJump: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 2.0 + 3.0 * (step * step) * (1.0 - step) * 2.79 + step * step * step; };
            case TElasticEnd: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * 0.7 + 3.0 * (step * step) * (1.0 - step) * 1.5 + step * step * step; };
            case TElasticStart: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * -0.5 + 3.0 * (step * step) * (1.0 - step) * 0.7 + step * step * step; };
            case TElasticBoth: interpolate = function(step) { var value: Float = 1.0 - step; return value * value * value * 0.0 + 3.0 * step * ((1.0 - step) * (1.0 - step)) * -0.62 + 3.0 * (step * step) * (1.0 - step) + step * step * step * 1.59; };
            case TBackOut: interpolate = function(step) { var s: Float = 1.70158; step = step / 1.0 - 1.0; return step * step * ((s + 1.0) * step + s) + 1.0; };
        }
        this.interpolate = interpolate;
        return this.type;
    }

    public function end(cb: (Void -> Void)): Tween {
        this.onEnd = cb;
        return this;
    }

    public function start(cb: (Void -> Void)): Tween {
        this.onStart = cb;
        return this;
    }

    public function update(cb: (Void -> Void)): Tween {
        this.onUpdate = cb;
        return this;
    }

    public function updateT(cb: ((Float) -> Void)): Tween {
        this.onUpdateT = cb;
        return this;
    }

    public function delayMs(d: Float): Void {
        var value: Float = d * this.tw.baseFps / 1000.0;
        this.delay = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
    }

    public function chainMs(to: Float, ease: TType, duration_ms: Null<Float>): Tween {
        var t: Tween = this.tw.create_(this.getter, this.setter, null, to, ease, duration_ms, true);
        t.paused = true;
        this.chainedEvent = function() {
        t.paused = false;
        t.from = t.getter();
    };
        return t;
    }

    public function endWithoutCallbacks(): Void {
        this.done = true;
    }

    public function complete(fl_allowLoop: Bool = false): Void {
        var v: Float = this.from + (this.to - this.from) * this.interpolate(1.0);
        if (this.pixelSnap) {
            var value: Float = (v > 0.0 ? v + 0.5 : (v < 0.0 ? v - 0.5 : 0.0));
            v = Std.int(value);
        }
        this.setter(v);
        this.onUpdate();
        this.onUpdateT(1.0);
        this.onEnd();
        this.chainedEvent();
        if (fl_allowLoop && (this.plays == -1 || this.plays > 1)) {
            if (this.plays != -1) {
                this.plays--;
            }
            if (this.backAndForth) {
                var tmp: Float;
                tmp = this.from;
                this.from = this.to;
                this.to = tmp;
            }
            this.n = this.ln = 0.0;
        } else {
            this.done = true;
        }
    }

    public function internalUpdate(dt: Float): Bool {
        if (this.done) {
            return true;
        }
        if (this.paused) {
            return false;
        }
        if (this.delay > 0) {
            this.delay--;
            return false;
        }
        if (this.onStart != null) {
            var cb: (Void -> Void) = this.onStart;
            this.onStart = null;
            cb();
        }
        var dist: Float = this.to - this.from;
        if (this.type == TType.TRand) {
            this.ln += (Std.random(100) < 33 ? this.speed * dt : 0.0);
        } else {
            this.ln += this.speed * dt;
        }
        this.n = this.interpolate(this.ln);
        if (this.ln < 1.0) {
            var val: Float;
            if (this.type != TType.TShake && this.type != TType.TShakeBoth) {
                val = this.from + this.n * dist;
            } else {
                if (this.type == TType.TShake) {
                    var from: Float;
                    from = this.from;
                    var random: Float;
                    random = Math.random();
                    var value: Float;
                    value = this.n * dist;
                    val = from + random * (value < 0.0 ? -value : value) * (dist > 0.0 ? 1 : -1);
                } else {
                    val = this.from + Math.random() * this.n * dist * (Std.random(2) * 2 - 1);
                }
            }
            if (this.pixelSnap) {
                var value2: Float;
                value2 = (val > 0.0 ? val + 0.5 : (val < 0.0 ? val - 0.5 : 0.0));
                val = Std.int(value2);
            }
            this.setter(val);
            this.onUpdate();
            this.onUpdateT(this.ln);
        } else {
            this.complete(true);
        }
        return this.done;
    }

    public dynamic function onUpdate(): Void {
    }

    public dynamic function onUpdateT(t: Float): Void {
    }

    public dynamic function onEnd(): Void {
    }

    public dynamic function onStart(): Void {
    }

    public dynamic function chainedEvent(): Void {
    }

    public dynamic function interpolate(v: Float): Float {
        return v;
    }
}
