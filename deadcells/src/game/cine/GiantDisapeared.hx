// This file has been completely decompiled.
package cine;

class GiantDisapeared extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != -1) {
            arg0Hero.onDirChange(-1);
        }
        arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(__anon_13715, 300, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo((this.hero.cx - 7) * 24, this.hero.cy * 24, null), 0, null);
        this.cm.__add(__anon_13717, 800, null);
        this.cm.__add(() -> this.hero.say(Lang.t.get("Mais où est-il passé?", null), null, null, null), 0, null);
        this.cm.__add(__anon_13719, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("sawGiantDisapeared", 1);
    }

    public static function __anon_13715(): Void {
    }

    public static function __anon_13717(): Void {
    }

    public static function __anon_13719(): Void {
    }
}
