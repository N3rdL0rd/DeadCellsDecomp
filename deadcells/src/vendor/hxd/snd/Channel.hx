package hxd.snd;

class Channel extends hxd.snd.ChannelBase {
    public static var ID: Int = 0;

    public var next: hxd.snd.Channel;
    public var manager: hxd.snd.Manager;
    public var source: hxd.snd.Manager.Source;
    public var id: Int;
    public var sound: hxd.res.Sound;
    public var duration: Float;
    public var soundGroup: hxd.snd.SoundGroup;
    public var channelGroup: hxd.snd.ChannelGroup;
    public var position: Float;
    public var pause: Bool;
    public var loop: Bool;
    public var audibleGain: Float;
    public var lastStamp: Float;
    public var isVirtual: Bool;
    public var isLoading: Bool;
    public var positionChanged: Bool;
    public var queue: Array<hxd.res.Sound>;

    public function new() {
        super();
        this.id = hxd.snd.Channel.ID++;
        this.set_pause(false);
        this.isVirtual = false;
        this.loop = false;
        this.queue = ([] : Array<hxd.res.Sound>);
        this.set_position(0.0);
        this.audibleGain = 1.0;
    }

    public function set_position(v: Float): Float {
        this.lastStamp = Sys.time();
        this.positionChanged = true;
        if (this.duration < v) {
            v = this.duration;
        } else {
            if (v < 0.0) {
                v = 0.0;
            }
        }
        this.position = v;
        return v;
    }

    public function set_pause(v: Bool): Bool {
        if (!v) {
            this.lastStamp = Sys.time();
        }
        this.pause = v;
        return v;
    }

    public override function updateCurrentVolume(now: Float): Void {
        if (this.pause && this.currentFade != null) {
            var f: { var duration: Float; var onEnd(default, never): (Void -> Void); var start: Float; var startVolume: Float; var targetVolume: Float; } = this.currentFade;
            this.currentFade = null;
            this.updateCurrentVolume(now);
            this.currentFade = f;
        }
        super.updateCurrentVolume(now);
        this.channelGroup.updateCurrentVolume(now);
        var currentVolume2: Float = this.currentVolume;
        var channelGroupCurrentVolume: Float = this.channelGroup.currentVolume;
        this.currentVolume = currentVolume2 * (channelGroupCurrentVolume * this.soundGroup.volume);
        if (this.manager != null) {
            var e: hxd.snd.Effect = null;
            for (e_it in this.channelGroup.effects) {
                e = e_it;
                this.currentVolume *= e.getVolumeModifier();
            }
            for (e in this.effects) {
                this.currentVolume *= e.getVolumeModifier();
            }
        }
    }

    public function calcAudibleGain(now: Float): Void {
        this.updateCurrentVolume(now);
        this.audibleGain = this.currentVolume;
        if (this.manager != null) {
            var e: hxd.snd.Effect = null;
            for (e_it in this.channelGroup.effects) {
                e = e_it;
                this.audibleGain = e.applyAudibleGainModifier(this.audibleGain);
            }
            for (e in this.effects) {
                this.audibleGain = e.applyAudibleGainModifier(this.audibleGain);
            }
        }
    }

    public function queueSound(sound: hxd.res.Sound): Void {
        this.queue.push(sound);
    }

    public function stop(): Void {
        if (this.manager != null) {
            this.manager.releaseChannel(this);
        }
    }

    public dynamic function onEnd(): Void {
    }
}
