package hxd.snd;

class ChannelBase {
    public var priority: Float;
    public var mute: Bool;
    public var effects: Array<hxd.snd.Effect>;
    public var bindedEffects: Array<hxd.snd.Effect>;
    public var volume: Float;
    public var currentFade: { var duration: Float; var onEnd(default, never): (Void -> Void); var start: Float; var startVolume: Float; var targetVolume: Float; };
    public var currentVolume: Float;

    public function new() {
        this.volume = 1.0;
        this.bindedEffects = ([] : Array<hxd.snd.Effect>);
        this.effects = ([] : Array<hxd.snd.Effect>);
        this.mute = false;
        this.priority = 0.0;
    }

    public function getEffect<T:hxd.snd.Effect>(etype: Class<T>): T {
        var e: hxd.snd.Effect;
        var check: Bool;
        var var2: Int = 0;
        var effects2: Array<hxd.snd.Effect> = cast this.effects;
        while (var2 < effects2.length) {
            e = effects2[var2];
            var2++;
            check = Std.is(e, etype);
            if (!check) {
                e = null;
            }
            if (e != null) {
                return (cast e : T);
            }
        }
        return null;
    }

    public function set_volume(v: Float): Float {
        this.currentFade = null;
        this.volume = v;
        return v;
    }

    public function fadeTo(volume: Float, time: Null<Float> = 1.0, onEnd: (Void -> Void)): Void {
        this.currentFade = cast { start: Sys.time(), duration: time, startVolume: this.volume, targetVolume: volume, onEnd: onEnd };
    }

    public function updateCurrentVolume(now: Float): Void {
        if (this.currentFade != null) {
            var f: { var duration: Float; var onEnd(default, never): (Void -> Void); var start: Float; var startVolume: Float; var targetVolume: Float; } = this.currentFade;
            var dt: Float = now - f.start;
            if (dt >= f.duration) {
                this.set_volume(f.targetVolume);
                if (f.onEnd != null) {
                    f.onEnd();
                }
            } else {
                this.set_volume(f.startVolume + dt / f.duration * (f.targetVolume - f.startVolume));
                this.currentFade = f;
            }
        }
        this.currentVolume = this.volume;
    }

    public function addEffect(e: hxd.snd.Effect): hxd.snd.Effect {
        if (e == null) {
            throw "Can't add null effect";
        }
        if (this.effects.indexOf(e, null) >= 0) {
            throw "effect already added on this channel";
        }
        this.effects.push(e);
        return e;
    }

    public function removeEffect(e: hxd.snd.Effect): Void {
        this.effects.remove(e);
    }
}
