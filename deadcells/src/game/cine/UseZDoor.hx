// This file has been completely decompiled.
package cine;

import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class UseZDoor extends GameCinematic {
    public function new(hero: en.Hero, door: Entity, onComplete: (Void -> Void)) {
        super();
        this.cm.create({
            this.heroWalkUntil(hero, (door.cx + door.xr) * 24.0, hero.dir, (null : (Void -> Void)));
            end;
            hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
            hero.spr.get_anim().play("walkOut", null, null).setSpeed(1.5);
            100;
        });
        this.cm.__add(function(): Void {

        this.tw.createMs(hero.sprAlpha, 1>0.0, 200);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.None;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function(): Void {
        onComplete();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }
}
