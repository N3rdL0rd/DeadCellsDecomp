package hxd.snd;

class Manager {
    public static var STREAM_DURATION: Float = 5.0;
    public static var STREAM_BUFFER_SAMPLE_COUNT: Int = 44100;
    public static var BUFFER_QUEUE_LENGTH: Int = 2;
    public static var MAX_SOURCES: Int = 16;
    public static var SOUND_BUFFER_CACHE_SIZE: Int = 256;
    public static var BUFFER_STREAM_SPLIT: Int = 16;
    public static var instance: hxd.snd.Manager;

    public var masterVolume: Float;
    public var masterSoundGroup: hxd.snd.SoundGroup;
    public var masterChannelGroup: hxd.snd.ChannelGroup;
    public var listener: hxd.snd.Listener;
    public var updateEvent: haxe.MainLoop.MainEvent;
    public var cachedBytes: haxe.io.Bytes;
    public var resampleBytes: haxe.io.Bytes;
    public var driver: hxd.snd.Driver;
    public var channels: hxd.snd.Channel;
    public var sources: Array<hxd.snd.Manager.Source>;
    public var now: Float;
    public var soundBufferCount: Int;
    public var soundBufferMap: haxe.ds.StringMap<hxd.snd.Manager.Buffer>;
    public var freeStreamBuffers: Array<hxd.snd.Manager.Buffer>;
    public var effectGC: Array<hxd.snd.Effect>;
    public var targetRate: Int;
    public var targetFormat: hxd.snd.SampleFormat;
    public var targetChannels: Int;

    public function new() {
        try {
            this.driver = new hxd.snd.openal.Driver();
        } catch (var1:Dynamic) {
            var check: Bool = Std.is(var1, String);
            if (!check) {
                throw var1;
            }
            var1;
            this.driver = null;
        }
        this.masterVolume = 1.0;
        this.masterSoundGroup = new hxd.snd.SoundGroup("master");
        this.masterChannelGroup = new hxd.snd.ChannelGroup("master");
        this.listener = new hxd.snd.Listener();
        this.soundBufferMap = new haxe.ds.StringMap<hxd.snd.Manager.Buffer>();
        this.freeStreamBuffers = ([] : Array<hxd.snd.Manager.Buffer>);
        this.effectGC = ([] : Array<hxd.snd.Effect>);
        this.soundBufferCount = 0;
        if (this.driver != null) {
            this.sources = ([] : Array<hxd.snd.Manager.Source>);
            var i: Int = 0;
            while (i < hxd.snd.Manager.MAX_SOURCES) {
                i++;
                this.sources.push(new hxd.snd.Manager.Source(this.driver));
            }
        }
        this.cachedBytes = haxe.io.Bytes.alloc(24);
        this.resampleBytes = haxe.io.Bytes.alloc(hxd.snd.Manager.STREAM_BUFFER_SAMPLE_COUNT * 2);
    }

    public static function regEffect(list: hxd.snd.Effect, e: hxd.snd.Effect): hxd.snd.Effect {
        var l: hxd.snd.Effect = list;
        while (l != null) {
            if (l == e) {
                return list;
            }
            l = l.next;
        }
        e.next = list;
        return e;
    }

    public static function get(): hxd.snd.Manager {
        if (hxd.snd.Manager.instance == null) {
            hxd.snd.Manager.instance = new hxd.snd.Manager();
            hxd.snd.Manager.instance.updateEvent = haxe.MainLoop.add(hxd.snd.Manager.instance.update);
            hxd.snd.Manager.instance.updateEvent.isBlocking = false;
        }
        return hxd.snd.Manager.instance;
    }

    public function getTmpBytes(size: Int): haxe.io.Bytes {
        if (this.cachedBytes.length < size) {
            this.cachedBytes = haxe.io.Bytes.alloc(size);
        }
        return this.cachedBytes;
    }

    public function getResampleBytes(size: Int): haxe.io.Bytes {
        if (this.resampleBytes.length < size) {
            this.resampleBytes = haxe.io.Bytes.alloc(size);
        }
        return this.resampleBytes;
    }

    public function play(sound: hxd.res.Sound, channelGroup: hxd.snd.ChannelGroup, soundGroup: hxd.snd.SoundGroup): hxd.snd.Channel {
        if (soundGroup == null) {
            soundGroup = this.masterSoundGroup;
        }
        if (channelGroup == null) {
            channelGroup = this.masterChannelGroup;
        }
        var sdat: hxd.snd.Data = sound.getData();
        if (sdat.samples == 0) {
            throw Std.string(sound) + " has no samples";
        }
        var c: hxd.snd.Channel = new hxd.snd.Channel();
        c.sound = sound;
        c.duration = sdat.get_duration();
        c.manager = this;
        c.soundGroup = soundGroup;
        c.channelGroup = channelGroup;
        c.next = this.channels;
        c.isLoading = sdat.isLoading();
        c.isVirtual = this.driver == null;
        this.channels = c;
        return c;
    }

    public function updateVirtualChannels(now: Float): Void {
        var c: hxd.snd.Channel = this.channels;
        while (c != null) {
            if (!c.pause && c.isVirtual && !c.isLoading) {
                var cLastStamp: Float = c.lastStamp;
                var var6: Float = now - c.lastStamp;
                c.set_position(c.position + (var6 < 0.0 ? 0.0 : var6));
                c.lastStamp = now;
                var next: hxd.snd.Channel = c.next;
                while (c.position >= c.duration) {
                    c.set_position(c.position - c.duration);
                    c.onEnd();
                    if (next != null && next.manager == null) {
                        next = null;
                    }
                    if (c.queue.length > 0) {
                        c.sound = c.queue.shift();
                        c.duration = c.sound.getData().get_duration();
                    } else {
                        if (!c.loop) {
                            this.releaseChannel(c);
                            break;
                        }
                    }
                }
                c = next;
            } else {
                c = c.next;
            }
        }
    }

    public function update(): Void {
        var s: hxd.snd.Manager.Source;
        var c: hxd.snd.Channel;
        var lastBuffer: hxd.snd.Manager.Buffer;
        var count: Int;
        var i: Int;
        var b: hxd.snd.Manager.Buffer;
        var playedSamples: Int;
        var snd: hxd.res.Sound;
        var var24: hxd.snd.Channel;
        var var191: hxd.snd.Channel;
        var var192: hxd.snd.Channel;
        var var194: Int;
        var var195: hxd.snd.Channel;
        var var197: Int;
        var var198: Int;
        var next2: hxd.snd.Channel;
        var var200: Int;
        var var204: hxd.snd.Channel;
        var next3: hxd.snd.Channel;
        var next7: hxd.snd.Channel;
        var next6: hxd.snd.Channel;
        var sgRefs: Null<Int>;
        var var222: Int;
        var var41: Null<Int>;
        var v: Float;
        var cBindedEffects: Array<hxd.snd.Effect>;
        var e: hxd.snd.Effect;
        var cChannelGroup: hxd.snd.ChannelGroup;
        var var335: hxd.snd.Effect;
        var var336: hxd.snd.Effect;
        var var338: Int;
        var var339: hxd.snd.Effect;
        var var341: Int;
        var var342: Int;
        var next4: hxd.snd.Effect;
        var var343: Int;
        var var347: hxd.snd.Effect;
        var next5: hxd.snd.Effect;
        var next9: hxd.snd.Effect;
        var next8: hxd.snd.Effect;
        var k1: String;
        var b1: hxd.snd.Manager.Buffer;
        this.now = Sys.time();
        if (this.driver == null) {
            this.updateVirtualChannels(this.now);
            return;
        }
        var s: hxd.snd.Manager.Source = null;
        for (s_it in this.sources) {
            s = s_it;
            c = s.channel;
            if (c == null) {
                continue;
            }
            if (c.positionChanged) {
                this.releaseSource(s);
            } else {
                lastBuffer = null;
                count = this.driver.getProcessedBuffers(s.handle);
                i = 0;
                while (i < count) {
                    i++;
                    b = this.unqueueBuffer(s);
                    if (b == null) {
                        continue;
                    }
                    lastBuffer = b;
                    if (b.isEnd) {
                        c.sound = b.sound;
                        c.duration = b.sound.getData().get_duration();
                        c.set_position(c.duration);
                        c.positionChanged = false;
                        c.onEnd();
                        s.start = 0;
                    }
                }
                if (s.buffers.length == 0) {
                    if (!lastBuffer.isEnd) {
                        c.set_position((lastBuffer.start + lastBuffer.samples) / lastBuffer.sampleRate);
                        this.releaseSource(s);
                    } else {
                        if (c.queue.length > 0) {
                            c.sound = c.queue[0];
                            c.duration = c.sound.getData().get_duration();
                            c.set_position(0.0);
                            this.releaseSource(s);
                        } else {
                            if (c.loop) {
                                c.set_position(0.0);
                                this.releaseSource(s);
                            } else {
                                this.releaseChannel(c);
                            }
                        }
                    }
                } else {
                    c.sound = s.buffers[0].sound;
                    c.duration = c.sound.getData().get_duration();
                    playedSamples = this.driver.getPlayedSampleCount(s.handle);
                    if (playedSamples < 0) {
                        playedSamples = 0;
                        c.set_position((s.start + playedSamples) / s.buffers[0].sampleRate);
                    } else {
                        c.set_position((s.start + playedSamples) / s.buffers[0].sampleRate);
                        c.positionChanged = false;
                    }
                    if (s.buffers.length < hxd.snd.Manager.BUFFER_QUEUE_LENGTH) {
                        b = s.buffers[Std.int((s.buffers.length : Int) - 1)];
                        if (!b.isEnd) {
                            this.queueBuffer(s, b.sound, b.start + b.samples);
                        } else {
                            if (c.queue.length > 0) {
                                snd = c.queue[0];
                                if (this.queueBuffer(s, snd, 0)) {
                                    c.queue.shift();
                                }
                            } else {
                                if (c.loop) {
                                    this.queueBuffer(s, b.sound, 0);
                                }
                            }
                        }
                    }
                }
            }
        }
        c = this.channels;
        while (c != null) {
            c.calcAudibleGain(this.now);
            if (c.isLoading && !c.sound.getData().isLoading()) {
                c.isLoading = false;
            }
            c.isVirtual = c.pause || c.mute || c.channelGroup.mute || c.audibleGain < 1e-05 || c.isLoading;
            c = c.next;
        }
        var var187: hxd.snd.Channel = this.channels;
        var sortChannel2: ((hxd.snd.Channel, hxd.snd.Channel) -> Int) = this.sortChannel;
        if (var187 == null) {
            var24 = null;
        } else {
            var var188: Int = 1;
            while (true) {
                var191 = var187;
                var187 = null;
                var192 = null;
                var194 = 0;
                while (var191 != null) {
                    var194++;
                    var195 = var191;
                    var197 = 0;
                    var198 = 0;
                    while (var198 < var188) {
                        var198++;
                        var197++;
                        next2 = var195.next;
                        var195 = next2;
                        if (next2 == null) {
                            break;
                        }
                    }
                    var200 = var188;
                    while (var197 > 0 || var200 > 0 && var195 != null) {
                        if (var197 == 0) {
                            var204 = var195;
                            next3 = var195.next;
                            var195 = var195.next;
                            var200--;
                        } else {
                            if (var200 != 0 && var195 != null && sortChannel2(var191, var195) > 0) {
                                var204 = var195;
                                next7 = var195.next;
                                var195 = var195.next;
                                var200--;
                            } else {
                                var204 = var191;
                                next6 = var191.next;
                                var191 = var191.next;
                                var197--;
                            }
                        }
                        if (var192 != null) {
                            var192.next = var204;
                        } else {
                            var187 = var204;
                        }
                        var192 = var204;
                    }
                    var191 = var195;
                }
                var192.next = null;
                if (var194 <= 1) {
                    break;
                }
                var188 *= 2;
            }
            var24 = var187;
        }
        this.channels = var24;
        var sgroupRefs: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        var audibleCount: Int = 0;
        c = this.channels;
        while (c != null) {
            if (c.isVirtual) {
                break;
            }
            audibleCount++;
            if (this.sources.length < audibleCount) {
                c.isVirtual = true;
            } else {
                if (c.soundGroup.maxAudible >= 0) {
                    sgRefs = sgroupRefs.get(c.soundGroup);
                    if (sgRefs == null) {
                        sgRefs = 0;
                    }
                    var222 = cast(sgRefs, Int);
                    var41 = var222 + 1;
                    if (c.soundGroup.maxAudible < cast(var41, Int)) {
                        c.isVirtual = true;
                        audibleCount--;
                    }
                    sgroupRefs.set(c.soundGroup, var41);
                }
            }
            c = c.next;
        }
        var s: hxd.snd.Manager.Source = null;
        for (s_it in this.sources) {
            s = s_it;
            if (s.channel != null && s.channel.isVirtual) {
                this.releaseSource(s);
            }
        }
        c = this.channels;
        while (c != null) {
            if (c.source == null && !c.isVirtual) {
                s = null;
                for (s2 in this.sources) {
                    if (s2.channel == null) {
                        s = s2;
                        break;
                    }
                }
                if (s == null) {
                    throw "could not get a source";
                }
                s.channel = c;
                c.source = s;
                var cSound: hxd.res.Sound = c.sound;
                var data: hxd.snd.Data = c.sound.getData();
                var cSoundGroup: hxd.snd.SoundGroup = c.soundGroup;
                this.checkTargetFormat(data, c.soundGroup.mono);
                var cPosition: Float = c.position;
                s.start = std.Math.floor(c.position * this.targetRate);
                if (s.start < 0) {
                    s.start = 0;
                }
                var cSound2: hxd.res.Sound = c.sound;
                this.queueBuffer(s, c.sound, s.start);
                c.positionChanged = false;
                c = c.next;
            } else {
                c = c.next;
            }
        }
        var usedEffects: hxd.snd.Effect = null;
        var s: hxd.snd.Manager.Source = null;
        for (s_it in this.sources) {
            s = s_it;
            c = s.channel;
            if (c == null) {
                continue;
            }
            v = c.currentVolume;
            if (s.volume != v) {
                if (v < 0.0) {
                    v = 0.0;
                }
                s.volume = v;
                this.driver.setSourceVolume(s.handle, v);
                if (v > 1.0) {
                    Sys.println('Could not set volume $v on ${Std.string(c.sound)}');
                }
            }
            if (!s.playing) {
                this.driver.playSource(s.handle);
                s.playing = true;
            }
            cBindedEffects = cast c.bindedEffects;
            i = c.bindedEffects.length;
            while (true) {
                i--;
                if (i < 0) {
                    break;
                }
                e = c.bindedEffects[i];
                if (c.effects.indexOf(e, null) < 0 && c.channelGroup.effects.indexOf(e, null) < 0) {
                    this.unbindEffect(c, s, e);
                }
            }
            cChannelGroup = c.channelGroup;
            var e: hxd.snd.Effect = null;
            for (e_it in c.channelGroup.effects) {
                e = e_it;
                if (c.bindedEffects.indexOf(e, null) < 0) {
                    this.bindEffect(c, s, e);
                }
            }
            var e: hxd.snd.Effect = null;
            for (e_it in c.effects) {
                e = e_it;
                if (c.bindedEffects.indexOf(e, null) < 0) {
                    this.bindEffect(c, s, e);
                }
            }
            for (e in c.bindedEffects) {
                usedEffects = hxd.snd.Manager.regEffect(usedEffects, e);
            }
        }
        var var51: hxd.snd.Effect = usedEffects;
        var sortEffect2: ((hxd.snd.Effect, hxd.snd.Effect) -> Int) = this.sortEffect;
        if (usedEffects == null) {
            usedEffects = null;
        } else {
            var var331: Int = 1;
            while (true) {
                var335 = var51;
                var51 = null;
                var336 = null;
                var338 = 0;
                while (var335 != null) {
                    var338++;
                    var339 = var335;
                    var341 = 0;
                    var342 = 0;
                    while (var342 < var331) {
                        var342++;
                        var341++;
                        next4 = var339.next;
                        var339 = next4;
                        if (next4 == null) {
                            break;
                        }
                    }
                    var343 = var331;
                    while (var341 > 0 || var343 > 0 && var339 != null) {
                        if (var341 == 0) {
                            var347 = var339;
                            next5 = var339.next;
                            var339 = var339.next;
                            var343--;
                        } else {
                            if (var343 != 0 && var339 != null && sortEffect2(var335, var339) > 0) {
                                var347 = var339;
                                next9 = var339.next;
                                var339 = var339.next;
                                var343--;
                            } else {
                                var347 = var335;
                                next8 = var335.next;
                                var335 = var335.next;
                                var341--;
                            }
                        }
                        if (var336 != null) {
                            var336.next = var347;
                        } else {
                            var51 = var347;
                        }
                        var336 = var347;
                    }
                    var335 = var339;
                }
                var336.next = null;
                if (var338 <= 1) {
                    break;
                }
                var331 *= 2;
            }
            usedEffects = var51;
        }
        e = usedEffects;
        while (e != null) {
            var eDriver: hxd.snd.Driver.EffectDriver = e.driver;
            e.driver.update(e);
            e = e.next;
        }
        for (s in this.sources) {
            c = s.channel;
            if (c == null) {
                continue;
            }
            for (e in c.bindedEffects) {
                e.driver.apply(e, s.handle);
            }
        }
        for (e in this.effectGC) {
            if (e.retainTime < this.now - e.lastStamp) {
                e.driver.release();
                this.effectGC.remove(e);
                break;
            }
        }
        this.updateVirtualChannels(this.now);
        this.listener.direction.normalize();
        this.listener.up.normalize();
        this.driver.setMasterVolume(this.masterVolume);
        this.driver.setListenerParams(this.listener.position, this.listener.direction, this.listener.up, this.listener.velocity);
        this.driver.update();
        if (this.soundBufferCount >= hxd.snd.Manager.SOUND_BUFFER_CACHE_SIZE) {
            var now: Float = Sys.time();
            var k: { function hasNext(): Bool; function next(): String; } = this.soundBufferMap.keys();
            while (k.hasNext()) {
                k1 = k.next();
                b1 = this.soundBufferMap.get(k1);
                if (b1.refs <= 0 && !(now < b1.lastStop + 60.0)) {
                    this.soundBufferMap.remove(k1);
                    b1.dispose();
                    this.soundBufferCount--;
                }
            }
        }
    }

    public function progressiveDecodeBuffer(s: hxd.snd.Manager.Source, snd: hxd.res.Sound, start: Int): Bool {
        var data: hxd.snd.Data = snd.getData();
        var samples: Int = std.Math.ceil(hxd.snd.Manager.STREAM_BUFFER_SAMPLE_COUNT / hxd.snd.Manager.BUFFER_STREAM_SPLIT);
        if (s.streamStart != start || s.streamSound != snd) {
            s.streamSound = snd;
            s.streamStart = start;
            s.streamPos = start;
        }
        var end: Int = start + hxd.snd.Manager.STREAM_BUFFER_SAMPLE_COUNT;
        if (s.streamPos == end) {
            return true;
        }
        var bpp: Int = data.getBytesPerSample();
        var reqSize: Int = hxd.snd.Manager.STREAM_BUFFER_SAMPLE_COUNT * bpp;
        if (s.streamBuffer == null || s.streamBuffer.length < reqSize) {
            s.streamBuffer = haxe.io.Bytes.alloc(reqSize);
            s.streamPos = start;
        }
        var remain: Int = end - s.streamPos;
        if (samples < remain) {
            remain = samples;
        }
        data.decode(s.streamBuffer, (s.streamPos - start) * bpp, s.streamPos, remain);
        s.streamPos += remain;
        return s.streamPos == end;
    }

    public function queueBuffer(s: hxd.snd.Manager.Source, snd: hxd.res.Sound, start: Int): Bool {
        var data: hxd.snd.Data = snd.getData();
        var sgroup: hxd.snd.SoundGroup = s.channel.soundGroup;
        var b: hxd.snd.Manager.Buffer = null;
        var duration: Float = data.get_duration();
        if (hxd.snd.Manager.STREAM_DURATION >= duration) {
            b = this.getSoundBuffer(snd, sgroup);
            this.driver.queueBuffer(s.handle, b.handle, start, true);
        } else {
            if (s.buffers.length > 0 && hxd.snd.Manager.BUFFER_STREAM_SPLIT > 1 && !this.progressiveDecodeBuffer(s, snd, start)) {
                return false;
            }
            b = this.getStreamBuffer(s, snd, sgroup, start);
            this.driver.queueBuffer(s.handle, b.handle, 0, b.isEnd);
        }
        s.buffers.push(b);
        return true;
    }

    public function unqueueBuffer(s: hxd.snd.Manager.Source): hxd.snd.Manager.Buffer {
        var var22: Int = 0;
        var b: hxd.snd.Manager.Buffer = null;
        try {
            var shift2: Dynamic = s.buffers.shift();
            var var6: hxd.snd.Manager.Buffer = shift2;
            b = var6;
            this.driver.unqueueBuffer(s.handle, b.handle);
            if (b.isStream) {
                this.freeStreamBuffers.unshift(var6);
            } else {
                var22 = var6.refs - 1;
                var6.refs = var22;
                if (var22 == 0) {
                    var6.lastStop = Sys.time();
                }
            }
        } catch (shift2:Dynamic) {
            var errorMessageSb: StringBuf = new StringBuf();
            errorMessageSb.add("[hxd.snd.Manager:unqueueBuffer] ");
            if (s != null) {
                errorMessageSb.add("s:true - s.buffers:" + Std.string(s.buffers != null) + " - ");
            }
            errorMessageSb.add("driver:" + Std.string(this.driver != null) + " - ");
            errorMessageSb.add("b:" + Std.string(b != null) + " - ");
            errorMessageSb.add("freeStreamBuffers:" + Std.string(this.freeStreamBuffers != null) + " - ");
        }
        return b;
    }

    public function bindEffect(c: hxd.snd.Channel, s: hxd.snd.Manager.Source, e: hxd.snd.Effect): Void {
        if (e.refs == 0 && !this.effectGC.remove(e)) {
            e.driver.acquire();
        }
        e.refs++;
        e.driver.bind(e, s.handle);
        c.bindedEffects.push(e);
    }

    public function unbindEffect(c: hxd.snd.Channel, s: hxd.snd.Manager.Source, e: hxd.snd.Effect): Void {
        e.driver.unbind(e, s.handle);
        c.bindedEffects.remove(e);
        var var12: Int = e.refs - 1;
        e.refs = var12;
        if (var12 == 0) {
            e.lastStamp = this.now;
            this.effectGC.push(e);
        }
    }

    public function releaseSource(s: hxd.snd.Manager.Source): Void {
        if (s.channel != null) {
            for (e in s.channel.bindedEffects.copy()) {
                this.unbindEffect(s.channel, s, e);
            }
            s.channel.bindedEffects = ([] : Array<hxd.snd.Effect>);
            s.channel.source = null;
            s.channel = null;
        }
        if (s.playing) {
            s.playing = false;
            this.driver.stopSource(s.handle);
            s.volume = -1.0;
        }
        while (s.buffers.length > 0) {
            this.unqueueBuffer(s);
        }
    }

    public function checkTargetFormat(dat: hxd.snd.Data, forceMono: Bool = false): Bool {
        this.targetRate = dat.samplingRate;
        this.targetChannels = (!forceMono && dat.channels != 1 ? 2 : 1);
        var var7: hxd.snd.SampleFormat = dat.sampleFormat;
        switch (var7) {
            case UI8:
                var7 = hxd.snd.SampleFormat.UI8;
            case I16:
                var7 = hxd.snd.SampleFormat.I16;
            case F32:
                var7 = hxd.snd.SampleFormat.I16;
        }
        this.targetFormat = var7;
        return this.targetChannels == dat.channels && this.targetFormat == dat.sampleFormat && this.targetRate == dat.samplingRate;
    }

    public function getSoundBuffer(snd: hxd.res.Sound, grp: hxd.snd.SoundGroup): hxd.snd.Manager.Buffer {
        var data: hxd.snd.Data = snd.getData();
        var mono: Bool = grp.mono;
        var key: String = snd.entry.get_path();
        if (mono && data.channels != 1) {
            key = key + "mono";
        }
        var b: hxd.snd.Manager.Buffer = this.soundBufferMap.get(key);
        if (b == null) {
            b = new hxd.snd.Manager.Buffer(this.driver);
            b.isStream = false;
            b.isEnd = true;
            b.sound = snd;
            this.soundBufferMap.set(key, b);
            data.load(() -> this.fillSoundBuffer(b, data, mono));
            this.soundBufferCount++;
        }
        b.refs++;
        return b;
    }

    public function fillSoundBuffer(buf: hxd.snd.Manager.Buffer, dat: hxd.snd.Data, forceMono: Bool = false): Void {
        var checkTargetFormat2: Bool = this.checkTargetFormat(dat, forceMono);
        if (!checkTargetFormat2) {
            dat = dat.resample(this.targetRate, this.targetFormat, this.targetChannels);
        }
        var length: Int = dat.samples * dat.getBytesPerSample();
        var bytes: haxe.io.Bytes = this.getTmpBytes(length);
        dat.decode(bytes, 0, 0, dat.samples);
        this.driver.setBufferData(buf.handle, bytes, length, this.targetFormat, this.targetChannels, this.targetRate);
        buf.sampleRate = this.targetRate;
        buf.samples = dat.samples;
    }

    public function getStreamBuffer(src: hxd.snd.Manager.Source, snd: hxd.res.Sound, grp: hxd.snd.SoundGroup, start: Int): hxd.snd.Manager.Buffer {
        var var20: haxe.io.Bytes;
        var bytes: haxe.io.Bytes;
        var var201: haxe.io.Bytes;
        var data: hxd.snd.Data = snd.getData();
        var b: hxd.snd.Manager.Buffer = this.freeStreamBuffers.shift();
        if (b == null) {
            b = new hxd.snd.Manager.Buffer(this.driver);
            b.isStream = true;
        }
        var samples: Int = hxd.snd.Manager.STREAM_BUFFER_SAMPLE_COUNT;
        if (start + samples >= data.samples) {
            samples = data.samples - start;
            b.isEnd = true;
        } else {
            b.isEnd = false;
        }
        b.sound = snd;
        b.samples = samples;
        b.start = start;
        var size: Int = samples * data.getBytesPerSample();
        if (src.streamSound == snd && src.streamStart == start) {
            while (!this.progressiveDecodeBuffer(src, snd, start)) {
            }
            var20 = src.streamBuffer;
            bytes = var20;
        } else {
            var20 = this.getTmpBytes(size);
            bytes = var20;
            data.decode(bytes, 0, start, samples);
        }
        if (!this.checkTargetFormat(data, grp.mono)) {
            var var38: Int = samples * this.targetChannels;
            var var39: Int = Type.enumIndex(this.targetFormat);
            switch (var39) {
                case 0:
                    var39 = 1;
                case 1:
                    var39 = 2;
                case 2:
                    var39 = 4;
            }
            size = var38 * var39;
            var resampleBytes: haxe.io.Bytes = this.getResampleBytes(var38 * var39);
            data.resampleBuffer(resampleBytes, 0, bytes, 0, this.targetRate, this.targetFormat, this.targetChannels, samples);
            var201 = resampleBytes;
        } else {
            var201 = var20;
        }
        this.driver.setBufferData(b.handle, var201, size, this.targetFormat, this.targetChannels, this.targetRate);
        b.sampleRate = this.targetRate;
        return b;
    }

    public function sortChannel(a: hxd.snd.Channel, b: hxd.snd.Channel): Int {
        if (a.isVirtual != b.isVirtual) {
            return (a.isVirtual ? 1 : -1);
        }
        if (a.channelGroup.priority != b.channelGroup.priority) {
            return (a.channelGroup.priority < b.channelGroup.priority ? 1 : -1);
        }
        if (a.priority != b.priority) {
            return (a.priority < b.priority ? 1 : -1);
        }
        if (a.audibleGain != b.audibleGain) {
            return (a.audibleGain < b.audibleGain ? 1 : -1);
        }
        return (a.id < b.id ? 1 : -1);
    }

    public function sortEffect(a: hxd.snd.Effect, b: hxd.snd.Effect): Int {
        return b.priority - a.priority;
    }

    public function releaseChannel(c: hxd.snd.Channel): Void {
        if (c.manager == null) {
            return;
        }
        if (this.channels == c) {
            this.channels = c.next;
        } else {
            var prev: hxd.snd.Channel = this.channels;
            while (prev.next != c) {
                prev = prev.next;
            }
            prev.next = c.next;
        }
        for (e in c.effects) {
            c.removeEffect(e);
        }
        if (c.source != null) {
            this.releaseSource(c.source);
        }
        c.next = null;
        c.manager = null;
        c.effects = null;
        c.bindedEffects = null;
        c.currentFade = null;
        var snd: hxd.res.Sound = c.sound;
        if (snd != null && snd.channel == c) {
            snd.channel = null;
        }
    }
}

class Source {
    public static var ID: Int = 0;

    public var id: Int;
    public var handle: hxd.snd.openal.AudioTypes.SourceHandle;
    public var channel: hxd.snd.Channel;
    public var buffers: Array<hxd.snd.Manager.Buffer>;
    public var volume: Float;
    public var playing: Bool;
    public var start: Int;
    public var streamSound: hxd.res.Sound;
    public var streamBuffer: haxe.io.Bytes;
    public var streamStart: Int;
    public var streamPos: Int;

    public function new(driver: hxd.snd.Driver) {
        this.start = 0;
        this.playing = false;
        this.volume = -1.0;
        this.id = hxd.snd.Manager.Source.ID++;
        this.handle = driver.createSource();
        this.buffers = ([] : Array<hxd.snd.Manager.Buffer>);
    }
}

class Buffer {
    public var handle: hxd.snd.openal.AudioTypes.BufferHandle;
    public var sound: hxd.res.Sound;
    public var isEnd: Bool;
    public var isStream: Bool;
    public var refs: Int;
    public var lastStop: Float;
    public var start: Int;
    public var samples: Int;
    public var sampleRate: Int;

    public function new(driver: hxd.snd.Driver) {
        this.handle = driver.createBuffer();
        this.refs = 0;
        this.lastStop = Sys.time();
    }

    public function dispose(): Void {
        hxd.snd.Manager.get().driver.destroyBuffer(this.handle);
    }
}
