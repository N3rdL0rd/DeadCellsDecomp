package hxd.snd.effect;

class LowPass extends hxd.snd.Effect {
    public var gainHF: Float;

    public function new() {
        super("lowpass");
        this.priority = 100;
        this.gainHF = 1.0;
    }
}
