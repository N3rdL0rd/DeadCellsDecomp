// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;

class BankEntering extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.BankEntrance, isOpen: Bool) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.lookAt(chest), 0, null);
        this.cm.__add(__anon_9848, 0, null);
        this.cm.__add(__anon_9851, 100, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(chest, null), 0, null);
        this.cm.__add(__anon_9853, 100, null);
        if (!isOpen) {
            this.cm.__add(() -> this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 38.0, 1, 2.0, null), 0, null);
            this.cm.__add(__anon_9855, 0, "walk");
            this.cm.__add(() -> hero.spr.get_anim().play("kickChest", null, null), 0, null);
            this.cm.__add(__anon_9857, 600, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.footKick(hero), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6), 0, null);
            this.cm.__add(() -> chest.open(hero), 0, null);
            this.cm.__add(__anon_9862, 500, null);
            this.cm.__add(__anon_9863, 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
        } else {
            this.cm.__add(() -> this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 20.0, 1, 2.0, null), 0, null);
            this.cm.__add(__anon_9868, 0, "");
            this.cm.__add(__anon_9869, 250, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, null, null, null), 0, null);
            this.cm.__add(() -> hero.bump(0.0, -0.6, null), 0, null);
            this.cm.__add(__anon_9872, 500, null);
            this.cm.__add(() -> chest.setDepth(Const.DP_ROOM_FRONT_HERO), 0, null);
            this.cm.__add(() -> hero.collisionMode = CollisionMode.None, 0, null);
            this.cm.__add(__anon_9875, 450, null);
            this.cm.__add(() -> hero.spr.get_anim().play("crouch", null, null).loop(null), 0, null);
            this.cm.__add(() -> hero.collisionMode = CollisionMode.Normal, 0, null);
            this.cm.__add(() -> this.enterBank(), 0, null);
        }
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public function enterBank(): Void {
        Main.ME.writeSave();
        cine.LevelTransition.goto("Bank");
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_9848(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.5, null, 500.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_9851(): Void {
    }

    public static function __anon_9853(): Void {
    }

    public static function __anon_9855(): Void {
    }

    public static function __anon_9857(): Void {
    }

    public static function __anon_9862(): Void {
    }

    public static function __anon_9863(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        var var7: (Void -> Dynamic) = () -> curLevelViewport.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> curLevelViewport.set_zoom(cast(var1, Float));
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    }

    public static function __anon_9868(): Void {
    }

    public static function __anon_9869(): Void {
    }

    public static function __anon_9872(): Void {
    }

    public static function __anon_9875(): Void {
    }
}
