// This file has been completely decompiled.
package cine.dlcp;

class EnterRichterCastle extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (hero.cx + 8) * 24, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_17785, 0, "walk");
        this.cm.__add(__anon_17786, 100, null);
        this.cm.__add(() -> hero.spr.get_anim().play("richter_idleToRichterPose", null, null).play("richterMode_richterPose", 99999, true), 0, null);
        this.cm.__add(__anon_17788, 1000, null);
        this.cm.__add(() -> hero.spr.get_anim().play("richterMode_richterPoseToIdle", null, null), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_17785(): Void {
    }

    public static function __anon_17786(): Void {
    }

    public static function __anon_17788(): Void {
    }
}
