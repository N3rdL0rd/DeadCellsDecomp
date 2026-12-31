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
        this.cm.create({
            this.heroWalkUntil(hero, (coll.cx + coll.xr) * 24.0 - 48.0, 1, () -> this.cm.signal("walk"));
            coll.lookAt(hero);
            end("walk");
            500;
            this.onResize();
            coll.say(Lang.t.get("Regardez qui voilà...", null), null, null, null);
            end;
            coll.say(Lang.t.get("On m'appelle le Collecteur. Je suis ce qui se rapproche le plus d'un type fréquentable ici-bas.", null), null, null, null);
            end;
            coll.say(Lang.t.get("En échange des CELLULES trouvées sur tes ennemis, je peux t'obtenir quelques petites choses utiles...", null), null, null, null);
            end;
            coll.say(Lang.t.get("Et si tu trouves des SCHEMAS, je te donnerai accès à des objets plus... expérimentaux, dirons-nous.", null), 5125663, null, null);
            end;
            this.onComplete();
            this.destroyed = true;
        });
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.create_(function(): Dynamic {
            return curLevelViewport.zoom;
        }, function(obj: Dynamic): Void {
            curLevelViewport.set_zoom(cast(obj, Float));
        }, null, 1.0, null, 500.0).update(curLevelViewport.updateSizes);
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
        new CollectorPanel(this.coll);
    }
}
