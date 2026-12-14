// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_7124 {
    Ctx(arg0: en.Hero, arg1: UseZDoor);
}

class UseZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: Entity, onComplete: (Void -> Void)) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_16769, 0, "");
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("walkOut", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
        this.cm.__add(__anon_16772, 100, null);
        this.cm.__add((__anon_16773).bind(__ClosureCtx_7124.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_16776, 100, null);
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.None, 0, null);
        this.cm.__add(__anon_16778, 100, null);
        this.cm.__add(() -> onComplete(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_16769(): Void {
    }

    public static function __anon_16772(): Void {
    }

    public static function __anon_16773(hero: __ClosureCtx_7124): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7124.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7124.Ctx(__param, _): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_7124.Ctx(__param, _): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 200);
    }

    public static function __anon_16776(): Void {
    }

    public static function __anon_16778(): Void {
    }
}
