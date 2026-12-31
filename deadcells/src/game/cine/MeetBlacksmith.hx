// This file has been completely decompiled.
package cine;

import ui.ForgeLegendary;

class MeetBlacksmith extends GameCinematic {
    public var bs: en.inter.npc.Blacksmith;

    public function new(bs: en.inter.npc.Blacksmith) {
        super();
        this.bs = bs;
        this.disableShowHUD = true;
        this.cm.create({
            pr.Game.ME.curLevel.viewport.track(bs, null);
            this.heroWalkUntil(pr.Game.ME.hero, (bs.cx + bs.xr) * 24.0 + bs.dir * 24 * 2.4, -bs.dir, (null : Void -> Void));
            end;
            pr.Game.ME.hero.lookAt(bs);
            100;
            pr.Game.ME.hero.lookAt(bs);
            300;
            bs.say(Lang.t.get("Oh, salut gamin.", null), null, null, null);
            end;
            bs.say(Lang.t.get("Tu a réussi à arriver jusqu'ici vivant.", null), null, null, null);
            end;
            bs.say(Lang.t.get("Enfin. \"Vivant\"... Si on peut dire ça.", null), null, null, null);
            end;
            bs.say(Lang.t.get("Je suis le Forgeron.", null), 9322765, null, null);
            end;
            this.closeAllSays();
            100;
            bs.headLookAt(pr.Game.ME.hero, true);
            300;
            300 >> pr.Game.ME.hero.spr.get_anim().play("remain", null, null).loop(null);
            bs.say(Lang.t.get("Je bosse avec le Collecteur, à côté.", null), null, null, null);
            end;
            this.closeAllSays();
            100;
            bs.headLookAt(pr.Game.ME.hero, null);
            300;
            pr.Game.ME.hero.spr.get_anim().play("yes", null, null);
            900;
            bs.say(Lang.t.get("Donc si t'as des Cellules, je peux améliorer ton équipement.", null), 2977954, null, null);
            end;
            this.closeAllSays();
            300;
            this.onComplete();
            this.destroyed = true;
        });
        this.onSkip = this.onComplete;
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        pr.Game.ME.hero.spr.get_anim().stopWithStateAnims();
        pr.Game.ME.user.story.incNpcProgress(this.bs.npcId);
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        new ForgeLegendary();
    }
}
