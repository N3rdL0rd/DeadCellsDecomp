package hxd.snd.openal;

class Driver implements hxd.snd.Driver {
    public var device: hl.Abstract<"alc_device">;
    public var context: hl.Abstract<"alc_context">;
    public var maxAuxiliarySends: Int;
    public var tmpBytes: haxe.io.Bytes;

    public function new() {
        this.tmpBytes = haxe.io.Bytes.alloc(24);
        this.device = Native.n31286_alc_open_device(null);
        this.context = Native.n31287_alc_create_context(this.device, null);
        Native.n31288_alc_make_context_current(this.context);
        Native.n31289_alc_load_extensions(this.device);
        Native.n31290_al_load_extensions();
        var bytes: haxe.io.Bytes = this.getTmpBytes(4);
        Native.n31291_alc_get_integerv(this.device, 131075, 1, (@:privateAccess bytes.b));
        this.maxAuxiliarySends = bytes.getInt32(0);
        hxd.snd.openal.Driver.checkAL("could not init openAL Driver");
    }

    public static function checkAL(msg: String): Int {
        var var10: String;
        var e: Int = Native.n31285_al_get_error();
        if (e != 0) {
            var var8: String = "AL Error : " + e;
            if (msg != null) {
                var10 = ", " + msg;
            } else {
                var10 = "";
            }
            throw var8 + var10;
        }
        return e;
    }

    public function getTmpBytes(size: Int): haxe.io.Bytes {
        if (this.tmpBytes.length < size) {
            this.tmpBytes = haxe.io.Bytes.alloc(size);
        }
        return this.tmpBytes;
    }

    public function setMasterVolume(value: Float): Void {
        hxd.snd.openal.Driver.checkAL(null);
        Native.n31292_al_listenerf(4106, value);
        hxd.snd.openal.Driver.checkAL("could not set master volume");
    }

    public function setListenerParams(position: h3d.Vector, direction: h3d.Vector, up: h3d.Vector, velocity: h3d.Vector): Void {
        Native.n31293_al_listener3f(4100, -position.x, position.y, position.z);
        var bytes: haxe.io.Bytes = this.getTmpBytes(24);
        bytes.setFloat(0, -direction.x);
        bytes.setFloat(4, direction.y);
        bytes.setFloat(8, direction.z);
        up.normalize();
        bytes.setFloat(12, -up.x);
        bytes.setFloat(16, up.y);
        bytes.setFloat(20, up.z);
        Native.n31294_al_listenerfv(4111, (@:privateAccess this.tmpBytes.b));
        if (velocity != null) {
            Native.n31293_al_listener3f(4102, -velocity.x, velocity.y, velocity.z);
        }
        hxd.snd.openal.Driver.checkAL("could not set listener params");
    }

    public function createSource(): hxd.snd.openal.AudioTypes.SourceHandle {
        var source: hxd.snd.openal.AudioTypes.SourceHandle = new hxd.snd.openal.AudioTypes.SourceHandle();
        var bytes: haxe.io.Bytes = this.getTmpBytes(4);
        Native.n31295_al_gen_sources(1, (@:privateAccess bytes.b));
        hxd.snd.openal.Driver.checkAL("could not create source");
        source.inst = bytes.getInt32(0);
        Native.n31296_al_sourcei(source.inst, 514, 1);
        hxd.snd.openal.Driver.checkAL(null);
        return source;
    }

    public function playSource(source: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        Native.n31297_al_source_play(source.inst);
        hxd.snd.openal.Driver.checkAL("could not play source");
        source.playing = true;
    }

    public function stopSource(source: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        Native.n31298_al_source_stop(source.inst);
        hxd.snd.openal.Driver.checkAL("could not stop source");
        source.playing = false;
    }

    public function setSourceVolume(source: hxd.snd.openal.AudioTypes.SourceHandle, value: Float): Void {
        Native.n31299_al_sourcef(source.inst, 4106, value);
        hxd.snd.openal.Driver.checkAL(null);
    }

    public function createBuffer(): hxd.snd.openal.AudioTypes.BufferHandle {
        var buffer: hxd.snd.openal.AudioTypes.BufferHandle = new hxd.snd.openal.AudioTypes.BufferHandle();
        var bytes: haxe.io.Bytes = this.getTmpBytes(4);
        Native.n31300_al_gen_buffers(1, (@:privateAccess bytes.b));
        hxd.snd.openal.Driver.checkAL("could not create buffer");
        buffer.inst = bytes.getInt32(0);
        return buffer;
    }

    public function destroyBuffer(buffer: hxd.snd.openal.AudioTypes.BufferHandle): Void {
        var bytes: haxe.io.Bytes = this.getTmpBytes(4);
        bytes.setInt32(0, buffer.inst);
        Native.n31301_al_delete_buffers(1, (@:privateAccess bytes.b));
        hxd.snd.openal.Driver.checkAL("could not destroy buffer");
    }

    public function setBufferData(buffer: hxd.snd.openal.AudioTypes.BufferHandle, data: haxe.io.Bytes, size: Int, format_: hxd.snd.SampleFormat, channelCount: Int, samplingRate: Int): Void {
        var var81: Int;
        var alFormat: Int;
        var var8: Int = Type.enumIndex(format_);
        switch (var8) {
            case 0:
                alFormat = (channelCount == 1 ? 4352 : 4354);
                var81 = alFormat;
            case 1:
                alFormat = (channelCount == 1 ? 4353 : 4355);
                var81 = alFormat;
            case 2:
                alFormat = (channelCount == 1 ? 4353 : 4355);
                var81 = alFormat;
            default:
                var81 = var8;
        }
        Native.n31302_al_buffer_data(buffer.inst, var81, (@:privateAccess data.b), size, samplingRate);
        hxd.snd.openal.Driver.checkAL("could not set buffer data");
    }

    public function getPlayedSampleCount(source: hxd.snd.openal.AudioTypes.SourceHandle): Int {
        var v: Int = source.sampleOffset + Native.n31303_al_get_sourcei(source.inst, 4133);
        if (v < 0) {
            v = 0;
        }
        return v;
    }

    public function getProcessedBuffers(source: hxd.snd.openal.AudioTypes.SourceHandle): Int {
        return Native.n31303_al_get_sourcei(source.inst, 4118);
    }

    public function queueBuffer(source: hxd.snd.openal.AudioTypes.SourceHandle, buffer: hxd.snd.openal.AudioTypes.BufferHandle, sampleStart: Int, endOfStream: Bool): Void {
        var bytes: haxe.io.Bytes = this.getTmpBytes(4);
        bytes.setInt32(0, buffer.inst);
        Native.n31304_al_source_queue_buffers(source.inst, 1, (@:privateAccess bytes.b));
        hxd.snd.openal.Driver.checkAL("could not queue buffer");
        if (Native.n31303_al_get_sourcei(source.inst, 4112) == 4116) {
            if (sampleStart > 0) {
                Native.n31296_al_sourcei(source.inst, 4133, sampleStart);
                hxd.snd.openal.Driver.checkAL(null);
                source.sampleOffset = -sampleStart;
            } else {
                source.sampleOffset = 0;
            }
            if (source.playing) {
                Native.n31297_al_source_play(source.inst);
                hxd.snd.openal.Driver.checkAL(null);
            }
        }
        buffer.isEnd = endOfStream;
    }

    public function unqueueBuffer(source: hxd.snd.openal.AudioTypes.SourceHandle, buffer: hxd.snd.openal.AudioTypes.BufferHandle): Void {
        var bytes: haxe.io.Bytes = this.getTmpBytes(4);
        bytes.setInt32(0, buffer.inst);
        Native.n31305_al_source_unqueue_buffers(source.inst, 1, (@:privateAccess bytes.b));
        hxd.snd.openal.Driver.checkAL("could not unqueue buffer");
        var size: Int = Native.n31306_al_get_bufferi(buffer.inst, 8196);
        hxd.snd.openal.Driver.checkAL(null);
        var bps: Float = Native.n31306_al_get_bufferi(buffer.inst, 8194) * Native.n31306_al_get_bufferi(buffer.inst, 8195) / 8.0;
        hxd.snd.openal.Driver.checkAL(null);
        var samples: Int = Std.int(size / bps);
        if (buffer.isEnd) {
            source.sampleOffset = 0;
        } else {
            source.sampleOffset += samples;
        }
    }

    public function update(): Void {
    }

    public function getEffectDriver(type: String): hxd.snd.Driver.EffectDriver {
        var var12: hxd.snd.Driver;
        switch (type) {
            case "lowpass":
                return new hxd.snd.openal.LowPassDriver(this);
            case "pitch":
                return new hxd.snd.openal.PitchDriver();
            case "reverb":
                return new hxd.snd.openal.ReverbDriver(this);
            case "spatialization":
                var12 = this;
            default:
                return new hxd.snd.Driver.EffectDriver();
        }
        return new hxd.snd.openal.SpatializationDriver(var12);
    }
}
