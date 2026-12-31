// This file has been completely decompiled.
package cine;

import ui.StatsPanel;

class MeetScribe extends GameCinematic {
    public var scr: en.inter.npc.Scribe;

    public function new(scr: en.inter.npc.Scribe) {
        super();
        this.scr = scr;
        var hero: en.Hero = pr.Game.ME.hero;
        this.disableShowHUD = true;
        super.closeAllSays();
        this.cm.create({
            pr.Game.ME.curLevel.viewport.track(scr, null);
            this.heroWalkUntil(hero, (scr.cx + scr.xr) * 24.0 + scr.dir * 24 * 2.6, -scr.dir, (null : (Void -> Void)));
            end;
            100;
            hero.lookAt(scr);
            200;
            scr.say(Lang.t.get("Je sais ce que vous avez fait.", null), null, null, null);
            end;
            this.closeAllSays();
            150;
            hero.spr.get_anim().play("me", null, null);
            1000;
            scr.say(Lang.t.get("Oui. Je connais TOUS vos petits secrets.", null), null, null, null);
            end;
            scr.say(Lang.t.get("Et je les consigne dans mon grimoire.", null), null, null, null);
            end;
            scr.say(Lang.t.get("C'est mon travail.", null), 12589080, null, null);
            end;
            scr.say(Lang.t.get("Vous tuez des trucs, je note.", null), null, null, null);
            end;
            this.closeAllSays();
            hero.spr.get_anim().play("yes", null, null);
            1200;
            this.onComplete();
            this.destroyed = true;
        });
        this.onSkip = this.onComplete;
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        pr.Game.ME.user.story.incNpcProgress(this.scr.npcId);
        pr.Game.ME.hero.spr.get_anim().stopWithStateAnims();
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        new StatsPanel();
    }
}
