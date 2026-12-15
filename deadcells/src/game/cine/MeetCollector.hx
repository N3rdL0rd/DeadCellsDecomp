// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.misc.Tweenie;
import ui.CollectorPanel;


class MeetCollector extends GameCinematic {
    public var hero: en.Hero;
    public var coll: en.inter.npc.Collector;

    public function new(hero: en.Hero, coll: en.inter.npc.Collector) {
        super();
        this.hero = hero;
        this.coll = coll;
        HUD.ME.hide(null);
        this.onSkip = this.onComplete;
        this.disableShowHUD = true;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

        this.heroWalkUntil(hero, (coll.cx + coll.xr) * 24.0 - 48.0, 1, () -> this.cm.signal("walk"));
    
        }, 0, null);
        this.cm.__add(function(): Void {
        coll.lookAt(hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.onResize();
    }, 0, null);
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("Regardez qui voilà...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("On m'appelle le Collecteur. Je suis ce qui se rapproche le plus d'un type fréquentable ici-bas.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("En échange des CELLULES trouvées sur tes ennemis, je peux t'obtenir quelques petites choses utiles...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        coll.say(Lang.t.get("Et si tu trouves des SCHEMAS, je te donnerai accès à des objets plus... expérimentaux, dirons-nous.", null), 5125663, null, null);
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
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
        new CollectorPanel(this.coll);
    }







}
