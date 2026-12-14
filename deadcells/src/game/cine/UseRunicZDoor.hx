// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_7116 {
    Ctx(arg0: en.Hero, arg1: UseRunicZDoor);
}

class UseRunicZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.zdoor.RunicZDoor, onComplete: (Void -> Void)) {
        super();
        this.cm.__beginNewQueue();
        if (!door.isOpen) {
            this.cm.__add(() -> this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 24.0, 1, 2.0, null), 0, null);
            this.cm.__add(__anon_16742, 0, "");
            this.cm.__add(() -> hero.spr.get_anim().play("kickChest", null, null), 0, null);
            this.cm.__add(__anon_16744, 625, null);
            this.cm.__add(() -> hero._level.viewport.shakeS(0.75, 0.0, 0.5), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.zdoorExplosion((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0 - door.hei * 0.5, -hero.dir, 14063996), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.4, null, null), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
            this.cm.__add(() -> door.open(), 0, null);
            this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.33, null, null), 200, null), 0, null);
            this.cm.__add(__anon_16753, 300, null);
        }
        this.cm.__add(() -> this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_16755, 0, "");
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("walkOut", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
        this.cm.__add(__anon_16758, 100, null);
        this.cm.__add((__anon_16759).bind(__ClosureCtx_7116.Ctx(hero, this)), 0, null);
        this.cm.__add(__anon_16762, 150, null);
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.None, 0, null);
        this.cm.__add(__anon_16764, 150, null);
        this.cm.__add(() -> onComplete(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_16742(): Void {
    }

    public static function __anon_16744(): Void {
    }

    public static function __anon_16753(): Void {
    }

    public static function __anon_16755(): Void {
    }

    public static function __anon_16758(): Void {
    }

    public static function __anon_16759(hero: __ClosureCtx_7116): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_7116.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_7116.Ctx(__param, _): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_7116.Ctx(__param, _): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, null, cast 250);
    }

    public static function __anon_16762(): Void {
    }

    public static function __anon_16764(): Void {
    }
}
