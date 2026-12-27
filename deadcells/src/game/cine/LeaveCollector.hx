// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.misc.Tweenie;


class LeaveCollector extends GameCinematic {
    public var hero: en.Hero;
    public var coll: en.inter.npc.Collector;

    public function new(hero: en.Hero, coll: en.inter.npc.Collector) {
        super();
        this.hero = hero;
        this.coll = coll;
        HUD.ME.hide(null);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (coll.cx + coll.xr) * 24.0 - 48.0, 1, () -> this.cm.signal("walk"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        hero.lookAt(coll);
    }, 0, null);
        this.cm.__add(function(): Void {
        coll.lookAt(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.onResize();
    }, 0, null);
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("Tout ce que tu achètes chez moi est PERMANENT. Même la mort ne saurait t'en priver.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("Autant dire que tu as tout intérêt à me ramener d'autres cellules si tu veux plus de puissance.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("Bon. Et maintenant, prisonnier...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("HORS DE MA VUE ! Ta présence m'ennuie.", null), 9051678, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onSkip = function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tw2: Tweenie = curLevelViewport.tw;
        tw2.create_(function(): Dynamic { return curLevelViewport.zoom; }, function(var1: Dynamic): Void { curLevelViewport.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        coll.closeSay();
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
        this.destroyed = true;
    };
    }










}
