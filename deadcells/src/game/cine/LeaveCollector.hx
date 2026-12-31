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
        this.cm.create({
            hero.spr.get_anim().stopWithStateAnims();
            this.heroWalkUntil(hero, (coll.cx + coll.xr) * 24.0 - 48.0, 1, () -> this.cm.signal("walk"));
            end("walk");
            hero.lookAt(coll);
            coll.lookAt(hero);
            200;
            this.onResize();
            coll.say(Lang.t.get("Tout ce que tu achètes chez moi est PERMANENT. Même la mort ne saurait t'en priver.", null), null, null, null);
            end;
            coll.say(Lang.t.get("Autant dire que tu as tout intérêt à me ramener d'autres cellules si tu veux plus de puissance.", null), null, null, null);
            end;
            coll.say(Lang.t.get("Bon. Et maintenant, prisonnier...", null), null, null, null);
            end;
            coll.say(Lang.t.get("HORS DE MA VUE ! Ta présence m'ennuie.", null), 9051678, null, null);
            end;
            pr.Game.ME.curLevel.viewport.track(hero, null);
            pr.Game.ME.curLevel.viewport.tweenZoom(1.0, 500.0);
            pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
            this.destroyed = true;
        });
        this.onSkip = function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.tw.createMs(curLevelViewport.zoom, 1.0, 500.0).update(curLevelViewport.updateSizes);
        coll.closeSay();
        pr.Game.ME.user.story.incNpcProgress(NpcId.Collector);
        this.destroyed = true;
    };
    }
}
