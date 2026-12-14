package hxd.snd.openal;

class LowPassDriver extends hxd.snd.Driver.EffectDriver {
    public var driver: hxd.snd.openal.Driver;
    public var inst: Int;

    public function new(driver: hxd.snd.openal.Driver) {
        super();
        this.driver = driver;
    }

    public override function acquire(): Void {
        var bytes: haxe.io.Bytes = this.driver.getTmpBytes(4);
        Native.n31327_al_gen_filters(1, (@:privateAccess bytes.b));
        this.inst = bytes.getInt32(0);
        Native.n31328_al_filteri(this.inst, 32769, 1);
    }

    public override function release(): Void {
        var bytes: haxe.io.Bytes = this.driver.getTmpBytes(4);
        bytes.setInt32(0, this.inst);
        Native.n31329_al_delete_filters(1, (@:privateAccess bytes.b));
    }

    public override function update(var1: Dynamic): Void {
        var e: hxd.snd.effect.LowPass = var1;
        Native.n31330_al_filterf(this.inst, 1, 1.0);
        Native.n31330_al_filterf(this.inst, 2, e.gainHF);
    }

    public override function apply(source: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.LowPass = source;
        Native.n31296_al_sourcei(var2.inst, 131077, this.inst);
    }

    public override function unbind(source: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.LowPass = source;
        Native.n31296_al_sourcei(var2.inst, 131077, 0);
    }
}
