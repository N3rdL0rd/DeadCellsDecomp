// This file has been completely decompiled.
package cine;

import achievements.EAchievement;

class FlyingSwordJealous extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, sword: en.pet.FlyingSword) {
        super();
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.hero.cancelVelocities(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_13399, 2000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> this.hero.lookAt(sword), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("interact", null, null).loop(null), 0, null);
        this.cm.__add(__anon_13403, 800, null);
        this.cm.__add(() -> this.hero.lookAt(sword), 0, null);
        this.cm.__add(() -> sword.swordSay(cast sword.killedPetDeck, 16723744, 1118481, true), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(__anon_13407, 800, null);
        this.cm.__add(() -> this.hero.lookAt(sword), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_13410, 1300, null);
        this.cm.__add(() -> this.hero.lookAt(sword), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_13413, 700, null);
        this.cm.__add(() -> this.hero.lookAt(sword), 0, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> Achievements.setAchievement(EAchievement.FEAT_FLYINGSWORD_JEALOUSY), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }

    public static function __anon_13399(): Void {
    }

    public static function __anon_13403(): Void {
    }

    public static function __anon_13407(): Void {
    }

    public static function __anon_13410(): Void {
    }

    public static function __anon_13413(): Void {
    }
}
