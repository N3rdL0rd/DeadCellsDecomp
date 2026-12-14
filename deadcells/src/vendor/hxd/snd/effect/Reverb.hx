package hxd.snd.effect;

class Reverb extends hxd.snd.Effect {
    public var wetDryMix: Float;
    public var room: Float;
    public var roomHF: Float;
    public var roomRolloffFactor: Float;
    public var decayTime: Float;
    public var decayHFRatio: Float;
    public var reflections: Float;
    public var reflectionsDelay: Float;
    public var reverb: Float;
    public var reverbDelay: Float;
    public var diffusion: Float;
    public var density: Float;
    public var hfReference: Float;

    public function new(preset: hxd.snd.effect.ReverbPreset) {
        super("reverb");
        this.wetDryMix = 100.0;
        this.loadPreset((preset != null ? preset : hxd.snd.effect.ReverbPreset.DEFAULT));
    }

    public function loadPreset(preset: hxd.snd.effect.ReverbPreset): Void {
        this.room = preset.room;
        this.roomHF = preset.roomHF;
        this.roomRolloffFactor = preset.roomRolloffFactor;
        this.decayTime = preset.decayTime;
        this.decayHFRatio = preset.decayHFRatio;
        this.reflections = preset.reflections;
        this.reflectionsDelay = preset.reflectionsDelay;
        this.reverb = preset.reverb;
        this.reverbDelay = preset.reverbDelay;
        this.diffusion = preset.diffusion;
        this.density = preset.density;
        this.hfReference = preset.hfReference;
    }
}
