// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AfterZDoor extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var cx: Int = hero.cx + hero.dir;
        var heroCy: Int = hero.cy;
        var hasColl: Bool;
        if (!(curLevelMap.hasColl(cx, heroCy))) {
            var curLevelMap2: LevelMap = pr.Game.ME.curLevel.map;
            var cx: Int = hero.cx + hero.dir * 2;
            var heroCy2: Int = hero.cy;
            hasColl = curLevelMap2.hasColl(cx, heroCy2);
        } else {
            hasColl = true;
        }
        var hasColl2: Bool;
        if (!hasColl) {
            var curLevelMap3: LevelMap = pr.Game.ME.curLevel.map;
            var cx: Int = hero.cx + hero.dir * 3;
            var heroCy3: Int = hero.cy;
            hasColl2 = curLevelMap3.hasColl(cx, heroCy3);
        } else {
            hasColl2 = true;
        }
        if (hasColl2) {
            var dir: Int = (hero.dir * -1 >= 0 ? 1 : -1);
            if (hero.onDirChange != null && hero.dir != dir) {
                hero.onDirChange(dir);
            }
            @:bypassAccessor hero.dir = dir;
        }
        this.cm.create({
            hero.set_sprAlpha(0.0);
            hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
            200;
        });
        this.cm.__add(function(): Void {

        this.tw.createMs(hero.sprAlpha, 0>1.0, 150);
        }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (hero.cx + hero.xr) * 24.0 + hero.dir * 24, hero.dir, (null : (Void -> Void)));
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
}
