package hxd.snd.openal;

class ReverbDriver extends hxd.snd.Driver.EffectDriver {
    public var driver: hxd.snd.openal.Driver;
    public var inst: Int;
    public var slot: Int;
    public var dryFilter: hxd.snd.effect.LowPass;

    public function new(driver: hxd.snd.openal.Driver) {
        super();
        this.driver = driver;
        this.dryFilter = new hxd.snd.effect.LowPass();
    }

    public override function acquire(): Void {
        var bytes: haxe.io.Bytes = this.driver.getTmpBytes(4);
        Native.n31331_al_gen_effects(1, (@:privateAccess bytes.b));
        this.inst = bytes.getInt32(0);
        if (Native.n31285_al_get_error() != 0) {
            throw "could not create an ALEffect instance";
        }
        Native.n31332_al_effecti(this.inst, 32769, 1);
        bytes = this.driver.getTmpBytes(4);
        Native.n31333_al_gen_auxiliary_effect_slots(1, (@:privateAccess bytes.b));
        this.slot = bytes.getInt32(0);
        if (Native.n31285_al_get_error() != 0) {
            throw "could not create an ALEffectSlot instance";
        }
        this.dryFilter.driver.acquire();
        this.dryFilter.gainHF = 1.0;
    }

    public override function release(): Void {
        Native.n31334_al_auxiliary_effect_sloti(this.slot, 1, 0);
        var bytes: haxe.io.Bytes = this.driver.getTmpBytes(4);
        bytes.setInt32(0, this.slot);
        Native.n31335_al_delete_auxiliary_effect_slots(1, (@:privateAccess bytes.b));
        bytes = this.driver.getTmpBytes(4);
        bytes.setInt32(0, this.inst);
        Native.n31336_al_delete_effects(1, (@:privateAccess bytes.b));
        this.dryFilter.driver.release();
    }

    public override function update(var1: Dynamic): Void {
        var e: hxd.snd.effect.Reverb = var1;
        Native.n31337_al_effectf(this.inst, 3, std.Math.pow(10.0, e.room / 100.0 / 20.0));
        Native.n31337_al_effectf(this.inst, 4, std.Math.pow(10.0, e.roomHF / 100.0 / 20.0));
        Native.n31337_al_effectf(this.inst, 12, e.roomRolloffFactor);
        Native.n31337_al_effectf(this.inst, 5, e.decayTime);
        Native.n31337_al_effectf(this.inst, 6, e.decayHFRatio);
        Native.n31337_al_effectf(this.inst, 7, std.Math.pow(10.0, e.reflections / 100.0 / 20.0));
        Native.n31337_al_effectf(this.inst, 8, e.reflectionsDelay);
        Native.n31337_al_effectf(this.inst, 9, std.Math.pow(10.0, e.reverb / 100.0 / 20.0));
        Native.n31337_al_effectf(this.inst, 10, e.reverbDelay);
        Native.n31337_al_effectf(this.inst, 2, e.diffusion / 100.0);
        Native.n31337_al_effectf(this.inst, 1, e.density / 100.0);
        Native.n31334_al_auxiliary_effect_sloti(this.slot, 1, this.inst);
        Native.n31338_al_auxiliary_effect_slotf(this.slot, 2, e.wetDryMix / 100.0);
        e.retainTime = e.decayTime + e.reflectionsDelay + e.reverbDelay;
    }

    public override function bind(s: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Reverb = s;
        var send: Int = var2.acquireAuxiliarySend(e);
        if (this.driver.maxAuxiliarySends < send + 1) {
            throw "too many auxiliary sends";
        }
    }

    public override function apply(s: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Reverb = s;
        var check: Bool = Std.is(e, hxd.snd.effect.Reverb);
        if (!check) {
            e = null;
        }
        var send: Int = var2.getAuxiliarySend(e);
        Native.n31339_al_source3i(var2.inst, 131078, this.slot, send, 0);
    }

    public override function unbind(s: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Reverb = s;
        var send: Int = var2.releaseAuxiliarySend(e);
        Native.n31339_al_source3i(var2.inst, 131078, 0, send, 0);
    }
}
