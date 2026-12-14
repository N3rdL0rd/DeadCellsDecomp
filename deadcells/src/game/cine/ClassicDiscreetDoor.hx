// This file has been completely decompiled.
package cine;

enum __ClosureCtx_5939 {
    Ctx(arg0: hxd.res.Sound, arg1: cine.ClassicDiscreetDoor);
}

enum __ClosureCtx_5942 {
    Ctx(arg0: en.Hero, arg1: cine.ClassicDiscreetDoor);
}

class ClassicDiscreetDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.Interactive, onWonder: (Void -> Void)) {
        var sfx: hxd.res.Sound;
        super();
        if (Std.is(door, en.inter.exit.BgDoor)) {
            sfx = (cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/daily_endbonus.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            sfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntilEntity(hero, door, 19.200000000000003, 2.0, null), 0, null);
        this.cm.__add(__anon_10193, 0, "");
        this.cm.__add(() -> hero.spr.get_anim().play("knocking", null, null).loop(null), 0, null);
        this.cm.__add((__anon_10195).bind(__ClosureCtx_5939.Ctx(sfx, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 600, null), 0, null);
        this.cm.__add((__anon_10199).bind(__ClosureCtx_5942.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_10201).bind(__ClosureCtx_5939.Ctx(sfx, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.5, 0.25), 850, null), 0, null);
        this.cm.__add((__anon_10205).bind(__ClosureCtx_5942.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_10207).bind(__ClosureCtx_5939.Ctx(sfx, this)), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.viewport.shakeS(0.0, 0.6, 0.5), 1200, null), 0, null);
        this.cm.__add((__anon_10211).bind(__ClosureCtx_5942.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_10213, 1300, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_10215, 500, null);
        this.cm.__add(() -> hero.spr.get_anim().play("what", null, null), 0, null);
        if (onWonder != null) {
            this.cm.__add(() -> onWonder(), 0, null);
        }
        this.cm.__add(__anon_10218, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_10193(): Void {
    }

    public static function __anon_10195(sfx: __ClosureCtx_5939): Void {
        (switch (sfx) { case __ClosureCtx_5939.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((switch (sfx) { case __ClosureCtx_5939.Ctx(__param, _): __param; }), 0.8, null, null), 600, null);
    }

    public static function __anon_10199(hero: __ClosureCtx_5942): Void {
        (switch (hero) { case __ClosureCtx_5942.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor(((switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).dir), 600, null);
    }

    public static function __anon_10201(sfx: __ClosureCtx_5939): Void {
        (switch (sfx) { case __ClosureCtx_5939.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((switch (sfx) { case __ClosureCtx_5939.Ctx(__param, _): __param; }), 0.6, null, null), 850, null);
    }

    public static function __anon_10205(hero: __ClosureCtx_5942): Void {
        (switch (hero) { case __ClosureCtx_5942.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor(((switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).dir), 850, null);
    }

    public static function __anon_10207(sfx: __ClosureCtx_5939): Void {
        (switch (sfx) { case __ClosureCtx_5939.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((switch (sfx) { case __ClosureCtx_5939.Ctx(__param, _): __param; }), 0.7, null, null), 1200, null);
    }

    public static function __anon_10211(hero: __ClosureCtx_5942): Void {
        (switch (hero) { case __ClosureCtx_5942.Ctx(_, __param): __param; }).cm.__addParallel(() -> pr.Game.ME.curLevel.fx.knockDoor(((switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).cx + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).dir * 20, ((switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).cy + (switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (hero) { case __ClosureCtx_5942.Ctx(__param, _): __param; }).dir), 1200, null);
    }

    public static function __anon_10213(): Void {
    }

    public static function __anon_10215(): Void {
    }

    public static function __anon_10218(): Void {
    }
}
