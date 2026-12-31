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
            this.tw.createMs(hero.sprAlpha, 1>0.0, 200);
            100;
            hero.heroHead.cineHeadMode = tool.HeadMode.None;
            100;
            onComplete();
            this.destroyed = true;
        });
    }
}
