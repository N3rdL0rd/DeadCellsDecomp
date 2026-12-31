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
        this.cm.create({
            this.heroWalkUntil(hero, (intern.cx + intern.xr) * 24.0 - 48.0, 1, () -> this.cm.signal("walk"));
            intern.lookAt(hero);
            intern.headFlip = false;
            end("walk");
            500;
            this.onResize();
            intern.say(Lang.t.get("Hello There! I was waiting for you.", null), null, null, null);
            end;
            intern.say(Lang.t.get("Someone keep leaving weird books all around the Island.", null), null, null, null);
            end;
            intern.say(Lang.t.get("I want to try some of the...uh... stuff written there.", null), null, null, null);
            end;
            intern.say(Lang.t.get("But I need cells, the sort you're carrying, for the experiments.", null), null, null, null);
            end;
            intern.say(Lang.t.get("Bring me some, and I will help you in exchange, would ya darling?", null), 5125663, null, null);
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
        pr.Game.ME.user.story.incNpcProgress(NpcId.CollectorIntern);
        this.intern.openPanel();
    }
}
