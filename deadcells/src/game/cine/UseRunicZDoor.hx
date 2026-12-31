// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class UseRunicZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: en.inter.zdoor.RunicZDoor, onComplete: (Void -> Void)) {
        super();
        this.cm.create({
            if (!door.isOpen) {
                this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0 - 24.0, 1, (null : (Void -> Void)));
                end;
                hero.spr.get_anim().play("kickChest", null, null);
                625;
                hero._level.viewport.shakeS(0.75, 0.0, 0.5);
                pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
                pr.Game.ME.curLevel.fx.zdoorExplosion((door.cx + door.xr) * 24.0, (door.cy + door.yr) * 24.0 - door.hei * 0.5, -hero.dir, 14063996);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_break, 0.4, null, null);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_knock, cast 1, null, null);
                door.open();
                200 >> pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.door_knock, 0.33, null, null);
                300;
            }
            this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, (null : (Void -> Void)));
            end;
            hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
            hero.spr.get_anim().play("walkOut", null, null).setSpeed(1.5);
            100;
        });
        this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return hero.sprAlpha; }, function(this_: Dynamic): Void { hero.set_sprAlpha(cast(this_, Float)); }, cast 1, 0.0, null, cast 250);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.None;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function(): Void {
        onComplete();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
}
