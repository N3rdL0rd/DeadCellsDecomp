package hxd.snd;

class SoundGroup {
    public var name: String;
    public var volume: Float;
    public var maxAudible: Int;
    public var mono: Bool;

    public function new(name: String) {
        this.name = name;
        this.maxAudible = -1;
        this.volume = 1.0;
        this.mono = false;
    }
}
