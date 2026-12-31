// This file has been completely decompiled.
package cine;

import achievements.EAchievement;

class FlyingSwordJealous extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, sword: en.pet.FlyingSword) {
        super();
        this.hero = h;
        this.cm.create({
            this.hero.cancelVelocities();
            this.hero.spr.get_anim().play("what", null, null);
            2000;
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.lookAt(sword);
            this.hero.spr.get_anim().play("interact", null, null).loop(null);
            800;
            this.hero.lookAt(sword);
            sword.swordSay(cast sword.killedPetDeck, 16723744, 1118481, true);
            this.hero.spr.get_anim().stopWithStateAnims();
            800;
            this.hero.lookAt(sword);
            this.hero.spr.get_anim().play("what", null, null);
            1300;
            this.hero.lookAt(sword);
            this.hero.spr.get_anim().play("what", null, null);
            700;
            this.hero.lookAt(sword);
            this.closeAllSays();
            Achievements.setAchievement(EAchievement.FEAT_FLYINGSWORD_JEALOUSY);
            this.destroyed = true;
        });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }
}
