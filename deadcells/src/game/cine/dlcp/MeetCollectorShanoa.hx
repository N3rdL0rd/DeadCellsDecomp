// This file has been completely decompiled.
package cine.dlcp;

import ui.HUD;
import libs.misc.Tweenie;
import ui.CollectorPanel;


class MeetCollectorShanoa extends GameCinematic {
    public var hero: en.Hero;
    public var shanoa: en.inter.npc.CollectorShanoa;

    public function new(hero: en.Hero, shanoa: en.inter.npc.CollectorShanoa) {
        super();
        this.hero = hero;
        this.shanoa = shanoa;
        HUD.ME.hide(null);
        this.onSkip = this.onComplete;
        this.disableShowHUD = true;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (shanoa.cx + shanoa.xr) * 24.0 - 72.0, 1, () -> this.cm.signal("walk"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.onResize();
    }, 0, null);
        this.cm.__add(function(): Void {
        shanoa.say(Lang.t.get("DLCP_SHANOA_INTRO_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        shanoa.say(Lang.t.get("DLCP_SHANOA_INTRO_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        shanoa.say(Lang.t.get("DLCP_SHANOA_INTRO_3", null), null, null, null);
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
        pr.Game.ME.user.story.incNpcProgress(NpcId.CollectorShanoa);
        new CollectorPanel(this.shanoa);
    }






}
