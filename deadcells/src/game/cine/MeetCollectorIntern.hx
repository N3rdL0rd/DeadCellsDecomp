// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.misc.Tweenie;


class MeetCollectorIntern extends GameCinematic {
    public var hero: en.Hero;
    public var intern: en.inter.npc.CollectorIntern;

    public function new(hero: en.Hero, intern: en.inter.npc.CollectorIntern) {
        super();
        this.hero = hero;
        this.intern = intern;
        HUD.ME.hide(null);
        this.onSkip = this.onComplete;
        this.disableShowHUD = true;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (intern.cx + intern.xr) * 24.0 - 48.0, 1, () -> this.cm.signal("walk"));
    
        }, 0, null);
        this.cm.__add(function(): Void {
        intern.lookAt(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        intern.headFlip = false;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.onResize();
    }, 0, null);
        this.cm.__add(function(): Void {
        intern.say(Lang.t.get("Hello There! I was waiting for you.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        intern.say(Lang.t.get("Someone keep leaving weird books all around the Island.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        intern.say(Lang.t.get("I want to try some of the...uh... stuff written there.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        intern.say(Lang.t.get("But I need cells, the sort you're carrying, for the experiments.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        intern.say(Lang.t.get("Bring me some, and I will help you in exchange, would ya darling?", null), 5125663, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.onComplete();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic {
            return curLevelViewport.zoom;
        }, function(var1: Dynamic): Void {
            curLevelViewport.set_zoom(cast(var1, Float));
        }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.user.story.incNpcProgress(NpcId.CollectorIntern);
        this.intern.openPanel();
    }








}
