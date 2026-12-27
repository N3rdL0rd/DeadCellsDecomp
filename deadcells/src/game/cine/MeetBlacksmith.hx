// This file has been completely decompiled.
package cine;

import ui.ForgeLegendary;

class MeetBlacksmith extends GameCinematic {
    public var bs: en.inter.npc.Blacksmith;

    public function new(bs: en.inter.npc.Blacksmith) {
        super();
        this.bs = bs;
        this.disableShowHUD = true;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(bs, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(pr.Game.ME.hero, (bs.cx + bs.xr) * 24.0 + bs.dir * 24 * 2.4, -bs.dir, 2.0, (null : Void -> Void));
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        pr.Game.ME.hero.lookAt(bs);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.hero.lookAt(bs);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        bs.say(Lang.t.get("Oh, salut gamin.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        bs.say(Lang.t.get("Tu a réussi à arriver jusqu'ici vivant.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        bs.say(Lang.t.get("Enfin. \"Vivant\"... Si on peut dire ça.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        bs.say(Lang.t.get("Je suis le Forgeron.", null), 9322765, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        bs.headLookAt(pr.Game.ME.hero, true);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        pr.Game.ME.hero.spr.get_anim().play("remain", null, null).loop(null);
    }, 300, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        bs.say(Lang.t.get("Je bosse avec le Collecteur, à côté.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        bs.headLookAt(pr.Game.ME.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.hero.spr.get_anim().play("yes", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 900, null);
        this.cm.__add(function(): Void {
        bs.say(Lang.t.get("Donc si t'as des Cellules, je peux améliorer ton équipement.", null), 2977954, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        this.onComplete();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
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
