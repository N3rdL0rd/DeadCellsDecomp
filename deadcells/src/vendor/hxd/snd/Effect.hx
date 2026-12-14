package hxd.snd;

class Effect {
    public var next: hxd.snd.Effect;
    public var refs: Int;
    public var retainTime: Float;
    public var lastStamp: Float;
    public var driver: hxd.snd.Driver.EffectDriver;
    public var priority: Int;

    public function new(type: String) {
        this.refs = 0;
        this.priority = 0;
        this.retainTime = 0.0;
        this.lastStamp = 0.0;
        var managerDriver: hxd.snd.Driver = hxd.snd.Manager.get().driver;
        if (managerDriver != null) {
            this.driver = managerDriver.getEffectDriver(type);
        }
    }

    public function applyAudibleGainModifier(v: Float): Float {
        return v;
    }

    public function getVolumeModifier(): Float {
        return 1.0;
    }
}
