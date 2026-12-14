package hxd.snd.openal;

class SpatializationDriver extends hxd.snd.Driver.EffectDriver {
    public var driver: hxd.snd.Driver;

    public function new(driver: hxd.snd.Driver) {
        super();
        this.driver = driver;
    }

    public override function bind(s: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Spatialization = s;
        Native.n31296_al_sourcei(var2.inst, 514, 0);
    }

    public override function apply(s: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var var56: Single;
        var e: hxd.snd.effect.Spatialization = s;
        var check: Bool = Std.is(e, hxd.snd.effect.Spatialization);
        if (!check) {
            e = null;
        }
        Native.n31340_al_source3f(var2.inst, 4100, -e.position.x, e.position.y, e.position.z);
        Native.n31340_al_source3f(var2.inst, 4102, -e.velocity.x, e.velocity.y, e.velocity.z);
        Native.n31340_al_source3f(var2.inst, 4101, -e.direction.x, e.direction.y, e.direction.z);
        Native.n31299_al_sourcef(var2.inst, 4128, e.referenceDistance);
        Native.n31299_al_sourcef(var2.inst, 4129, e.rollOffFactor);
        var inst2: Int = var2.inst;
        if (e.maxDistance == null) {
            var56 = 3.40282347e+38;
        } else {
            var56 = cast(e.maxDistance, Float);
        }
        Native.n31299_al_sourcef(inst2, 4131, var56);
    }

    public override function unbind(s: Dynamic, var2: hxd.snd.openal.AudioTypes.SourceHandle): Void {
        var e: hxd.snd.effect.Spatialization = s;
        Native.n31296_al_sourcei(var2.inst, 514, 1);
        Native.n31340_al_source3f(var2.inst, 4100, (0 : Single), (0 : Single), (0 : Single));
        Native.n31340_al_source3f(var2.inst, 4102, (0 : Single), (0 : Single), (0 : Single));
        Native.n31340_al_source3f(var2.inst, 4101, (0 : Single), (0 : Single), (0 : Single));
    }
}
