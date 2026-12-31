// This file has been completely decompiled.
package cine.dlcp;

class EnterRichterCastle extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        this.cm.create({
            this.heroWalkUntil(hero, (hero.cx + 8) * 24, 1, (null : (Void -> Void)));
            end("walk");
            100;
            hero.spr.get_anim().play("richter_idleToRichterPose", null, null).play("richterMode_richterPose", 99999, true);
            1000;
            hero.spr.get_anim().play("richterMode_richterPoseToIdle", null, null);
            this.destroyed = true;
        });
    }
}
