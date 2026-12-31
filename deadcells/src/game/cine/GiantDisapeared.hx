// This file has been completely decompiled.
package cine;

class GiantDisapeared extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        this.cm.create({
            this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.dir = -1;
            300;
            pr.Game.ME.curLevel.viewport.goTo((this.hero.cx - 7) * 24, this.hero.cy * 24, null);
            800;
            this.hero.say(Lang.t.get("Mais où est-il passé?", null), null, null, null);
            end;
            this.closeAllSays();
            this.destroyed = true;
        });
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("sawGiantDisapeared", 1);
    }
}
