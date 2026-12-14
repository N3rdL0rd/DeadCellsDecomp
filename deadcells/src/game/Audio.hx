// This file has been completely decompiled.
import libs.Process;
import libs.data.GetAudio;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_4920 {
    Ctx(arg0: Float, arg1: Audio);
}

class Audio extends Process {
    public static var ME: Audio;
    public static var a: GetAudio;

    public var musicChanGroup: hxd.snd.ChannelGroup;
    public var jingleChanGroup: hxd.snd.ChannelGroup;
    public var uiChanGroup: hxd.snd.ChannelGroup;
    public var sfxChanGroup: hxd.snd.ChannelGroup;
    public var ambientChanGroup: hxd.snd.ChannelGroup;
    public var sfxActiveChanGroup: hxd.snd.ChannelGroup;
    public var sfxEnmChanGroup: hxd.snd.ChannelGroup;
    public var sfxEnvChanGroup: hxd.snd.ChannelGroup;
    public var sfxHeroChanGroup: hxd.snd.ChannelGroup;
    public var sfxInterChanGroup: hxd.snd.ChannelGroup;
    public var sfxNpcChanGroup: hxd.snd.ChannelGroup;
    public var sfxWeaponChanGroup: hxd.snd.ChannelGroup;
    public var ambientSoundGroup: hxd.snd.SoundGroup;
    public var localEventSoundGroup: hxd.snd.SoundGroup;
    public var speechEventSoundGroup: hxd.snd.SoundGroup;
    public var currentMusicName: String;
    public var reverbMix: Float;
    public var keyFrameCineMute: Bool;
    public var music: hxd.snd.Channel;
    public var musicOverride: hxd.snd.Channel;
    public var reverbChanGroups: Array<hxd.snd.ChannelGroup>;
    public var reverb: hxd.snd.effect.Reverb;
    public var levelFilter: hxd.snd.effect.LowPass;
    public var musicFilter: hxd.snd.effect.LowPass;
    public var modalEffectMix: Float;
    public var jingleEffectMix: Float;
    public var timeEffectMix: Float;
    public var musicVolumeOverride: Float;
    public var reportedAudioErrors: haxe.ds.StringMap<Dynamic>;

    public function new(p: Process) {
        this.musicVolumeOverride = 1.0;
        this.keyFrameCineMute = false;
        super(p);
        Audio.ME = this;
        hxd.snd.Manager.get();
        Audio.a = new GetAudio();
        this.reportedAudioErrors = new haxe.ds.StringMap<Dynamic>();
        Audio.a.onAudioError = function(path: String) {
        if (!this.reportedAudioErrors.exists(path)) {
            this.reportedAudioErrors.set(path, true);
            tool.ErrorHandler.reportError("MISSING SOUND : " + path, false, false);
        }
        tool.log.LogUtils.logError("MISSING SOUND : " + path, cast { fileName: "src/Audio.hx", lineNumber: 72, className: "Audio", methodName: "new" });
    };
        this.musicChanGroup = new hxd.snd.ChannelGroup("music");
        this.jingleChanGroup = new hxd.snd.ChannelGroup("jingle");
        this.uiChanGroup = new hxd.snd.ChannelGroup("ui");
        this.sfxChanGroup = new hxd.snd.ChannelGroup("sfx");
        this.ambientChanGroup = new hxd.snd.ChannelGroup("ambient");
        this.musicChanGroup.priority = 100.0;
        this.uiChanGroup.priority = 90.0;
        this.jingleChanGroup.priority = 85.0;
        this.sfxChanGroup.priority = 80.0;
        this.ambientChanGroup.priority = 10.0;
        this.sfxActiveChanGroup = new hxd.snd.ChannelGroup("sfx_act");
        this.sfxEnmChanGroup = new hxd.snd.ChannelGroup("sfx_enm");
        this.sfxEnvChanGroup = new hxd.snd.ChannelGroup("sfx_env");
        this.sfxHeroChanGroup = new hxd.snd.ChannelGroup("sfx_hero");
        this.sfxInterChanGroup = new hxd.snd.ChannelGroup("sfx_inter");
        this.sfxNpcChanGroup = new hxd.snd.ChannelGroup("sfx_npc");
        this.sfxWeaponChanGroup = new hxd.snd.ChannelGroup("sfx_weap");
        Main.ME.options.applyVolumes();
        this.updatePriorities();
        this.ambientSoundGroup = new hxd.snd.SoundGroup("ambient");
        this.ambientSoundGroup.mono = true;
        this.ambientSoundGroup.maxAudible = 3;
        this.localEventSoundGroup = new hxd.snd.SoundGroup("spatializedEvent");
        this.localEventSoundGroup.mono = true;
        this.speechEventSoundGroup = new hxd.snd.SoundGroup("speechEvent");
        this.speechEventSoundGroup.maxAudible = 4;
        this.reverbChanGroups = [this.sfxChanGroup, this.sfxActiveChanGroup, this.sfxEnmChanGroup, this.sfxEnvChanGroup, this.sfxHeroChanGroup, this.sfxInterChanGroup, this.sfxNpcChanGroup, this.sfxWeaponChanGroup, this.ambientChanGroup];
        this.set_reverbMix(0.5);
        this.levelFilter = new hxd.snd.effect.LowPass();
        this.musicFilter = new hxd.snd.effect.LowPass();
        (cast this.musicChanGroup.addEffect(this.musicFilter) : hxd.snd.effect.LowPass);
        (cast this.ambientChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxActiveChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxEnmChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxEnvChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxHeroChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxInterChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxNpcChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        (cast this.sfxWeaponChanGroup.addEffect(this.levelFilter) : hxd.snd.effect.LowPass);
        this.reset();
    }

    public function reset(): Void {
        this.modalEffectMix = 0.0;
        this.jingleEffectMix = 0.0;
        this.timeEffectMix = 0.0;
        this.musicVolumeOverride = 1.0;
        this.stopMusic(null);
        this.setReverb(null);
    }

    public function setReverb(preset: hxd.snd.effect.ReverbPreset): Void {
        var e: hxd.snd.effect.Reverb;
        if (preset == null) {
            for (rcg in this.reverbChanGroups) {
                e = (cast rcg.getEffect(hxd.snd.effect.Reverb) : hxd.snd.effect.Reverb);
                if (e != null) {
                    rcg.removeEffect(e);
                }
            }
            this.reverb = null;
            return;
        }
        if (this.reverb == null) {
            this.reverb = new hxd.snd.effect.Reverb(preset);
            for (rcg in this.reverbChanGroups) {
                (cast rcg.addEffect(this.reverb) : hxd.snd.effect.Reverb);
            }
        } else {
            this.reverb.loadPreset(preset);
        }
        this.set_reverbMix(this.reverbMix);
    }

    public function set_reverbMix(v: Float): Float {
        if (this.reverb != null) {
            this.reverb.wetDryMix = v * 100.0;
        }
        this.reverbMix = v;
        return v;
    }

    public function playMusic(loop: hxd.res.Sound, intro: hxd.res.Sound): hxd.snd.Channel {
        if (this.music != null) {
            this.music.stop();
        }
        if (intro == null) {
            this.music = loop.play(true, null, this.musicChanGroup, null);
        } else {
            this.music = intro.play(true, null, this.musicChanGroup, null);
            this.music.queueSound(loop);
        }
        this.currentMusicName = loop.entry.get_path();
        return this.music;
    }

    public function stopMusic(d: Null<Float> = -1.0): Void {
        this.currentMusicName = null;
        if (this.music != null) {
            if (cast(d, Float) <= 0.0) {
                this.music.stop();
            } else {
                this.music.fadeTo(0.0, d, this.music.stop);
            }
            this.music = null;
        }
        if (this.musicOverride != null) {
            if (cast(d, Float) <= 0.0) {
                this.musicOverride.stop();
            } else {
                this.musicOverride.fadeTo(0.0, d, this.musicOverride.stop);
            }
            this.musicOverride = null;
        }
    }

    public function fadeMusicToVolume(volume: Float, d: Null<Float> = -1.0, onEndCb: (Void -> Void)): Void {
        this.fadeMainMusicToVolume(volume, d, onEndCb);
        this.fadeOverrideMusicToVolume(volume, d, onEndCb);
    }

    public function fadeMainMusicToVolume(volume: Float, d: Null<Float> = -1.0, onEndCb: (Void -> Void)): Void {
        if (this.music != null) {
            if (cast(d, Float) <= 0.0) {
                this.music.set_volume(volume);
            } else {
                this.music.fadeTo(volume, d, onEndCb);
            }
        }
    }

    public function fadeOverrideMusicToVolume(volume: Float, d: Null<Float> = -1.0, onEndCb: (Void -> Void)): Void {
        if (this.musicOverride != null) {
            if (cast(d, Float) <= 0.0) {
                this.musicOverride.set_volume(volume);
            } else {
                this.musicOverride.fadeTo(volume, d, onEndCb);
            }
        }
    }

    public function overrideMusic(loop: hxd.res.Sound, intro: hxd.res.Sound, crossFadeTime: Null<Float> = 0.75): Void {
        if (this.musicOverride != null) {
            this.musicOverride.stop();
        }
        if (intro == null) {
            this.musicOverride = loop.play(true, null, this.musicChanGroup, null);
        } else {
            this.musicOverride = intro.play(true, null, this.musicChanGroup, null);
            this.musicOverride.queueSound(loop);
        }
        this.musicOverride.set_volume(0.0);
        if (this.music != null) {
            this.music.fadeTo(0.0, crossFadeTime, null);
        }
        this.musicOverride.fadeTo(1.0, crossFadeTime, null);
    }

    public function stopOverrideMusic(crossFadeTime: Null<Float> = 0.75): Void {
        if (this.musicOverride == null) {
            return;
        }
        if (this.music != null) {
            this.music.fadeTo(1.0, crossFadeTime, null);
        }
        this.musicOverride.fadeTo(0.0, crossFadeTime, this.musicOverride.stop);
        this.musicOverride = null;
    }

    public function setOverrideMusicPosition(position: Float = 0.0): Void {
        var var19: Float;
        if (this.musicOverride == null) {
            return;
        }
        if (this.musicOverride.duration < position) {
            var var5: Float = position - this.musicOverride.duration * Math.floor(position / this.musicOverride.duration);
            var musicOverrideDuration: Float = this.musicOverride.duration;
            if (var5 < 0.0) {
                var19 = 0.0;
            } else {
                if (musicOverrideDuration < var5) {
                    var19 = musicOverrideDuration;
                } else {
                    var19 = var5;
                }
            }
            position = var19;
        }
        this.musicOverride.set_position(position);
    }

    public function getOverrideMusicPosition(): Float {
        if (this.musicOverride == null) {
            return 0.0;
        }
        return this.musicOverride.position;
    }

    public function playUIEvent(snd: hxd.res.Sound, volume: Null<Float> = 1.0): hxd.snd.Channel {
        return snd.play(null, volume, this.uiChanGroup, null);
    }

    public function playSpeechEvent(snd: hxd.res.Sound, volume: Null<Float> = 1.0, pitch: Null<Float>): Void {
        var var18: Float;
        var c: hxd.snd.Channel = snd.play(null, volume, this.sfxNpcChanGroup, this.speechEventSoundGroup);
        if (pitch != 1.0) {
            var e: hxd.snd.effect.Pitch = new hxd.snd.effect.Pitch();
            if (pitch != null) {
                var18 = cast(pitch, Float);
            } else {
                var18 = 0.95 + Math.random() * 0.1;
            }
            e.value = var18;
            (cast c.addEffect(e) : hxd.snd.effect.Pitch);
        }
    }

    public function fadeTimeDistortEffect(tgt: Float, time: Float = 0.25): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.timeEffectMix;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.timeEffectMix = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = Tweenie.inlineL357(tw2, var8, var10, null, tgt, time * 1000.0);
    }

    public function fadeModalEffect(tgt: Float, time: Float = 0.25): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.modalEffectMix;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.modalEffectMix = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = Tweenie.inlineL357(tw2, var8, var10, null, tgt, time * 1000.0);
    }

    public function overrideMusicVolume(tgt: Float, time: Float = 0.25): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.musicVolumeOverride;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.musicVolumeOverride = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = Tweenie.inlineL357(tw2, var8, var10, null, tgt, time * 1000.0);
    }

    public function playJingle(snd: hxd.res.Sound, musicWaitTime: Float = 1.0, musicOutTime: Float = 0.25, musicInTime: Float = 4.0): hxd.snd.Channel {
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var chan: hxd.snd.Channel = snd.play(null, null, this.jingleChanGroup, null);
        var tw2: Tweenie = this.tw;
        var var16: (Void -> Dynamic) = () -> this.jingleEffectMix;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (_setV) -> this.jingleEffectMix = cast(_setV, Float);
        var19 = var18;
        var _tween: Tween = Tweenie.inlineL357(tw2, var17, var19, null, 1.0, musicOutTime * 1000.0);
        this.delayer.addS(null, (__anon_6285).bind(__ClosureCtx_4920.Ctx(musicInTime, this)), musicWaitTime);
        return chan;
    }

    public override function update(): Void {
        var var45: Float;
        var var52: Float;
        var var61: Float;
        var var80: Float;
        var var89: Float;
        var var98: Float;
        var var107: Float;
        var var116: Float;
        var var125: Float;
        var var134: Float;
        super.update();
        var modalEffectGain: Float = -0.25 * this.modalEffectMix + 1.0;
        var modalEffectGainHF: Float = -0.95 * this.modalEffectMix + 1.0;
        var jingleEffectGain: Float = -0.25 * this.jingleEffectMix + 1.0;
        var jingleEffectGainHF: Float = -0.98 * this.jingleEffectMix + 1.0;
        var timeEffectGainHF: Float = -0.98 * this.timeEffectMix + 1.0;
        var options2: Options = Main.ME.options;
        var ambientChanGroup2: hxd.snd.ChannelGroup = this.ambientChanGroup;
        if (options2.mute) {
            var45 = 0.0;
        } else {
            var45 = options2.ambientVolume;
        }
        ambientChanGroup2.set_volume(var45 * modalEffectGain);
        var options3: Options = Main.ME.options;
        var musicChanGroup2: hxd.snd.ChannelGroup = this.musicChanGroup;
        if (options3.mute) {
            var52 = 0.0;
        } else {
            var52 = options3.musicVolume;
        }
        musicChanGroup2.set_volume(var52 * modalEffectGain * jingleEffectGain * this.musicVolumeOverride);
        var options4: Options = Main.ME.options;
        var sfxChanGroup2: hxd.snd.ChannelGroup = this.sfxChanGroup;
        if (options4.mute) {
            var61 = 0.0;
        } else {
            var61 = options4.sfxVolume;
        }
        sfxChanGroup2.set_volume(var61 * modalEffectGain);
        if (this.keyFrameCineMute) {
            this.sfxActiveChanGroup.set_volume(this.sfxEnmChanGroup.set_volume(this.sfxEnvChanGroup.set_volume(this.sfxHeroChanGroup.set_volume(this.sfxInterChanGroup.set_volume(this.sfxNpcChanGroup.set_volume(this.sfxWeaponChanGroup.set_volume(this.sfxChanGroup.set_volume(0.0))))))));
        } else {
            var options5: Options = Main.ME.options;
            var sfxActiveChanGroup2: hxd.snd.ChannelGroup = this.sfxActiveChanGroup;
            var sfxActVolume2: Float = options5.sfxActVolume;
            if (options5.mute) {
                var80 = 0.0;
            } else {
                var80 = options5.sfxVolume;
            }
            sfxActiveChanGroup2.set_volume(sfxActVolume2 * var80 * modalEffectGain);
            var options6: Options = Main.ME.options;
            var sfxEnmChanGroup2: hxd.snd.ChannelGroup = this.sfxEnmChanGroup;
            var sfxEnmVolume2: Float = options6.sfxEnmVolume;
            if (options6.mute) {
                var89 = 0.0;
            } else {
                var89 = options6.sfxVolume;
            }
            sfxEnmChanGroup2.set_volume(sfxEnmVolume2 * var89 * modalEffectGain);
            var options7: Options = Main.ME.options;
            var sfxEnvChanGroup2: hxd.snd.ChannelGroup = this.sfxEnvChanGroup;
            var sfxEnvVolume2: Float = options7.sfxEnvVolume;
            if (options7.mute) {
                var98 = 0.0;
            } else {
                var98 = options7.sfxVolume;
            }
            sfxEnvChanGroup2.set_volume(sfxEnvVolume2 * var98 * modalEffectGain);
            var options8: Options = Main.ME.options;
            var sfxHeroChanGroup2: hxd.snd.ChannelGroup = this.sfxHeroChanGroup;
            var sfxHeroVolume2: Float = options8.sfxHeroVolume;
            if (options8.mute) {
                var107 = 0.0;
            } else {
                var107 = options8.sfxVolume;
            }
            sfxHeroChanGroup2.set_volume(sfxHeroVolume2 * var107 * modalEffectGain);
            var options9: Options = Main.ME.options;
            var sfxInterChanGroup2: hxd.snd.ChannelGroup = this.sfxInterChanGroup;
            var sfxInterVolume2: Float = options9.sfxInterVolume;
            if (options9.mute) {
                var116 = 0.0;
            } else {
                var116 = options9.sfxVolume;
            }
            sfxInterChanGroup2.set_volume(sfxInterVolume2 * var116 * modalEffectGain);
            var options10: Options = Main.ME.options;
            var sfxNpcChanGroup2: hxd.snd.ChannelGroup = this.sfxNpcChanGroup;
            var sfxNpcVolume2: Float = options10.sfxNpcVolume;
            if (options10.mute) {
                var125 = 0.0;
            } else {
                var125 = options10.sfxVolume;
            }
            sfxNpcChanGroup2.set_volume(sfxNpcVolume2 * var125 * modalEffectGain);
            var options11: Options = Main.ME.options;
            var sfxWeaponChanGroup2: hxd.snd.ChannelGroup = this.sfxWeaponChanGroup;
            var sfxWeapVolume2: Float = options11.sfxWeapVolume;
            if (options11.mute) {
                var134 = 0.0;
            } else {
                var134 = options11.sfxVolume;
            }
            sfxWeaponChanGroup2.set_volume(sfxWeapVolume2 * var134 * modalEffectGain);
        }
        this.levelFilter.gainHF = modalEffectGainHF * timeEffectGainHF;
        this.musicFilter.gainHF = modalEffectGainHF * jingleEffectGainHF * timeEffectGainHF;
        this.updatePriorities();
    }

    public function updatePriorities(): Void {
        if (Main.ME.options.sfxThreshold == -1) {
            this.sfxActiveChanGroup.priority = this.sfxChanGroup.priority;
            this.sfxEnmChanGroup.priority = this.sfxChanGroup.priority;
            this.sfxEnvChanGroup.priority = this.sfxChanGroup.priority;
            this.sfxHeroChanGroup.priority = this.sfxChanGroup.priority;
            this.sfxInterChanGroup.priority = this.sfxChanGroup.priority;
            this.sfxNpcChanGroup.priority = this.sfxChanGroup.priority;
            this.sfxWeaponChanGroup.priority = this.sfxChanGroup.priority;
        } else {
            var minPrio: Float = this.ambientChanGroup.priority + 1.0;
            var maxPrio: Float = this.sfxChanGroup.priority - 1.0;
            var prioPreset: SfxPrioPreset = Main.ME.options.sfxPrioPresets[Main.ME.options.sfxPrioPresetId];
            this.sfxActiveChanGroup.priority = minPrio + prioPreset.sfxActPriority * (maxPrio - minPrio);
            this.sfxEnmChanGroup.priority = minPrio + prioPreset.sfxEnmPriority * (maxPrio - minPrio);
            this.sfxEnvChanGroup.priority = minPrio + prioPreset.sfxEnvPriority * (maxPrio - minPrio);
            this.sfxHeroChanGroup.priority = minPrio + prioPreset.sfxHeroPriority * (maxPrio - minPrio);
            this.sfxInterChanGroup.priority = minPrio + prioPreset.sfxInterPriority * (maxPrio - minPrio);
            this.sfxNpcChanGroup.priority = minPrio + prioPreset.sfxNpcPriority * (maxPrio - minPrio);
            this.sfxWeaponChanGroup.priority = minPrio + prioPreset.sfxWeapPriority * (maxPrio - minPrio);
        }
    }

    public static function __anon_6285(musicInTime: __ClosureCtx_4920): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (musicInTime) { case __ClosureCtx_4920.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (musicInTime) { case __ClosureCtx_4920.Ctx(_, __param): __param; }).jingleEffectMix;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (musicInTime) { case __ClosureCtx_4920.Ctx(_, __param): __param; }).jingleEffectMix = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, (switch (musicInTime) { case __ClosureCtx_4920.Ctx(__param, _): __param; }) * 1000.0);
    }
}
