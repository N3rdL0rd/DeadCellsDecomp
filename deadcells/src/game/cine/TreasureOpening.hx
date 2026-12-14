// This file has been completely decompiled.
package cine;

import libs.misc.Tweenie;

class TreasureOpening extends GameCinematic {
    public function new(hero: en.Hero, chest: en.inter.TreasureChest) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.lookAt(chest), 0, null);
        this.cm.__add(__anon_16543, 0, null);
        this.cm.__add(__anon_16546, 100, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(chest, null), 0, null);
        this.cm.__add(__anon_16548, 100, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (chest.cx + chest.xr) * 24.0 - 38.0, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_16550, 0, "walk");
        this.cm.__add(() -> hero.spr.get_anim().play("kickChest", null, null), 0, null);
        this.cm.__add(__anon_16552, 600, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.footKick(hero), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6), 0, null);
        if (chest.isTrapped) {
            this.cm.__add(() -> chest.open(hero), 0, null);
        } else {
            this.cm.__add(() -> chest.open(hero), 0, null);
            this.cm.__add(__anon_16558, 1000, null);
        }
        this.cm.__add(__anon_16559, 0, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, null), 0, null);
        this.cm.__add(() -> hero.setAffectS(5, 0.3, 0.0, null), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_16543(): Void {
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

    public static function __anon_16546(): Void {
    }

    public static function __anon_16548(): Void {
    }

    public static function __anon_16550(): Void {
    }

    public static function __anon_16552(): Void {
    }

    public static function __anon_16558(): Void {
    }

    public static function __anon_16559(): Void {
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
}
