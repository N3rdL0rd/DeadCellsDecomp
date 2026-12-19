// This file has been completely decompiled.
package cine;

import level.LevelMap;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;


class AfterZDoor extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        var var25: Int = hero.cx + hero.dir;
        var heroCy: Int = hero.cy;
        var var16: Bool;
        if (!(curLevelMap.hasColl(var25, heroCy))) {
            var curLevelMap2: LevelMap = pr.Game.ME.curLevel.map;
            var var45: Int = hero.cx + hero.dir * 2;
            var heroCy2: Int = hero.cy;
            var16 = curLevelMap2.hasColl(var45, heroCy2);
        } else {
            var16 = true;
        }
        var var19: Bool;
        if (!var16) {
            var curLevelMap3: LevelMap = pr.Game.ME.curLevel.map;
            var var69: Int = hero.cx + hero.dir * 3;
            var heroCy3: Int = hero.cy;
            var19 = curLevelMap3.hasColl(var69, heroCy3);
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
        this.cm.__add(function(): Void {
        hero.set_sprAlpha(0.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {

        
        var tw2: Tweenie = this.tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero.sprAlpha; }, function(this_: Dynamic): Void { hero.set_sprAlpha(cast(this_, Float)); }, cast 0, 1.0, null, cast 150);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (hero.cx + hero.xr) * 24.0 + hero.dir * 24, hero.dir, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 150, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }





}
