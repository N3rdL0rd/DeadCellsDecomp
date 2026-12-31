// This file has been completely decompiled.
package cine;

import ui.ForgeUnderground;

class MeetSmallBS extends GameCinematic {
    public var sbs: en.inter.npc.SmallBlacksmith;

    public function new(sbs: en.inter.npc.SmallBlacksmith) {
        super();
        this.sbs = sbs;
        this.sbs = sbs;
        var hero: en.Hero = pr.Game.ME.hero;
        this.disableShowHUD = true;
        super.closeAllSays();
        this.cm.create({
            pr.Game.ME.curLevel.viewport.track(sbs, null);
            this.heroWalkUntil(hero, (sbs.cx + sbs.xr) * 24.0 - sbs.dir * 24 * 2.4, -sbs.dir, (null : (Void -> Void)));
            end;
            hero.lookAt(sbs);
            100;
            hero.lookAt(sbs);
            300;
            sbs.say(Lang.t.get("Hé toi là !", null), null, null, null);
            end;
            sbs.say(Lang.t.get("J'bosse pour le Forgeron !", null), null, null, null);
            end;
            sbs.say(Lang.t.get("J'peux t'retaper ton matos pour pas cher...", null), null, null, null);
            end;
            this.closeAllSays();
            200;
            sbs.say(Lang.t.get("Je suis pas censé me trouver là, hein...", null), 8717059, null, null);
            end;
            this.closeAllSays();
            400;
            sbs.say(Lang.t.get("Ca reste entre nous ok ?", null), 8717059, null, null);
            end;
            this.closeAllSays();
            300;
            hero.spr.get_anim().play("what", null, null);
            500;
            hero.spr.get_anim().play("yes", null, null);
            900;
            sbs.say(Lang.t.get("Bon alors vas y, t'as combien sur toi ?", null), null, null, null);
            end;
            this.closeAllSays();
            200;
            this.onComplete();
            this.destroyed = true;
        });
        this.onSkip = this.onComplete;
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        pr.Game.ME.hero.spr.get_anim().stopWithStateAnims();
        pr.Game.ME.user.story.incNpcProgress(this.sbs.npcId);
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        new ForgeUnderground();
    }
}
