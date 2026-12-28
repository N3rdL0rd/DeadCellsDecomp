// This file has been completely decompiled.
package cine.dlcp;

class EnterRichterCastle extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (hero.cx + 8) * 24, 1, (null : (Void -> Void)));
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 0, "walk");
        this.cm.__add(function(): Void {


        }, 100, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("richter_idleToRichterPose", null, null).play("richterMode_richterPose", 99999, true);
    }, 0, null);
        this.cm.__add(function(): Void {


        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("richterMode_richterPoseToIdle", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }



}
