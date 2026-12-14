// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_7089 {
    Ctx(arg0: en.Hero, arg1: UseBRDoor);
}

class UseBRDoor extends GameCinematic {
    public function new(hero: en.Hero, door: Entity, onComplete: (Void -> Void)) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 10.0, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_16641, 0, "");
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        this.cm.__add(() -> hero.hasGravity = false, 0, null);
        this.cm.__add(function() {
        var loop2: AnimManager = hero.spr.get_anim().play("stairs", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 1.0;
        }
    }, 0, null);
        this.cm.__add(__anon_16645, 150, null);
        this.cm.__add((__anon_16646).bind(__ClosureCtx_7089.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_16649).bind(__ClosureCtx_7089.Ctx(hero, this)), 0, null);
        this.cm.__add((__anon_16652).bind(__ClosureCtx_7089.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_16655, 300, null);
        this.cm.__add((__anon_16656).bind(__ClosureCtx_7089.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_16659, 1200, null);
        this.cm.__add(() -> hero.sprScaleX = hero.sprScaleY = 1.0, 0, null);
        this.cm.__add(() -> hero.hasGravity = true, 0, null);
        this.cm.__add(() -> onComplete(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_16641(): Void {
    }

    public static function __anon_16645(): Void {
    }

    public static function __anon_16646(hero: __ClosureCtx_7089): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7089.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> ((switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).sprScaleX + (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).sprScaleY) * 0.5;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).sprScaleX = (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).sprScaleY = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.8, TType.TLinear, 1300.0);
    }

    public static function __anon_16649(hero: __ClosureCtx_7089): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7089.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).yr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).yr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, TType.TLinear, 1300.0);
    }

    public static function __anon_16652(hero: __ClosureCtx_7089): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7089.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).xr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).xr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).xr + 1.3, TType.TLinear, 1300.0);
    }

    public static function __anon_16655(): Void {
    }

    public static function __anon_16656(hero: __ClosureCtx_7089): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7089.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_7089.Ctx(__param, _): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 1000);
    }

    public static function __anon_16659(): Void {
    }
}
