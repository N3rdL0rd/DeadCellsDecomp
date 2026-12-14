// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_5867 {
    Ctx(arg0: en.Hero, arg1: AfterZDoor);
}

class AfterZDoor extends GameCinematic {
    public function new(hero: en.Hero) {
        var var16: Bool;
        var var19: Bool;
        super();
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var var25: Int = hero.cx + hero.dir;
        var heroCy: Int = hero.cy;
        if (!(var25 < 0 || var25 >= curLevelMap.wid || heroCy < 0 || heroCy >= curLevelMap.hei || curLevelMap.collisions[var25 + heroCy * curLevelMap.wid] & 1 != 0)) {
            var curLevelMap2: LevelMap = pr.Game.ME.curLevel.map;
            var var45: Int = hero.cx + hero.dir * 2;
            var heroCy2: Int = hero.cy;
            var16 = var45 < 0 || var45 >= curLevelMap2.wid || heroCy2 < 0 || heroCy2 >= curLevelMap2.hei || curLevelMap2.collisions[var45 + heroCy2 * curLevelMap2.wid] & 1 != 0;
        } else {
            var16 = true;
        }
        if (!var16) {
            var curLevelMap3: LevelMap = pr.Game.ME.curLevel.map;
            var var69: Int = hero.cx + hero.dir * 3;
            var heroCy3: Int = hero.cy;
            var19 = var69 < 0 || var69 >= curLevelMap3.wid || heroCy3 < 0 || heroCy3 >= curLevelMap3.hei || curLevelMap3.collisions[var69 + heroCy3 * curLevelMap3.wid] & 1 != 0;
        } else {
            var19 = true;
        }
        if (var19) {
            var var91: Int = (hero.dir * -1 >= 0 ? 1 : -1);
            if (hero.onDirChange != null && hero.dir != var91) {
                hero.onDirChange(var91);
            }
            hero.dir = var91;
        }
        this.cm.__beginNewQueue();
        this.cm.__add(() -> hero.set_sprAlpha(0.0), 0, null);
        this.cm.__add(() -> hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye, 0, null);
        this.cm.__add(__anon_9711, 200, null);
        this.cm.__add((__anon_9712).bind(__ClosureCtx_5867.Ctx(hero, this)), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (hero.cx + hero.xr) * 24.0 + hero.dir * 24, hero.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_9716, 150, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_9711(): Void {
    }

    public static function __anon_9712(hero: __ClosureCtx_5867): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hero) { case __ClosureCtx_5867.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hero) { case __ClosureCtx_5867.Ctx(__param, _): __param; }).sprAlpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hero) { case __ClosureCtx_5867.Ctx(__param, _): __param; }).set_sprAlpha(cast(this_, Float));
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 0, 1.0, null, cast 150);
    }

    public static function __anon_9716(): Void {
    }
}
