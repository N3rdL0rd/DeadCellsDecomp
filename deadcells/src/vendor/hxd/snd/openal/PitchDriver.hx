package hxd.snd.openal;

class PitchDriver extends hxd.snd.Driver.EffectDriver {
    public function new() {
        super();
    }

    public override function apply(source: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Pitch = source;
        Native.n31299_al_sourcef(var2.inst, 4099, Std.downcast(e, hxd.snd.effect.Pitch).value);
    }

    public override function unbind(source: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Pitch = source;
        Native.n31299_al_sourcef(var2.inst, 4099, 1.0);
    }
}
