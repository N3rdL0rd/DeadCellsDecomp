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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(sbs, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (sbs.cx + sbs.xr) * 24.0 - sbs.dir * 24 * 2.4, -sbs.dir, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.lookAt(sbs);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        hero.lookAt(sbs);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        sbs.say(Lang.t.get("Hé toi là !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        sbs.say(Lang.t.get("J'bosse pour le Forgeron !", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        sbs.say(Lang.t.get("J'peux t'retaper ton matos pour pas cher...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        sbs.say(Lang.t.get("Je suis pas censé me trouver là, hein...", null), 8717059, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {
        sbs.say(Lang.t.get("Ca reste entre nous ok ?", null), 8717059, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 300, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("yes", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 900, null);
        this.cm.__add(function(): Void {
        sbs.say(Lang.t.get("Bon alors vas y, t'as combien sur toi ?", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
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
        pr.Game.ME.user.story.incNpcProgress(this.sbs.npcId);
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        new ForgeUnderground();
    }















}
