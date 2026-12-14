// This file has been completely decompiled.
package cine;

import ui.StatsPanel;

class MeetScribe extends GameCinematic {
    public var scr: en.inter.npc.Scribe;

    public function new(scr: en.inter.npc.Scribe) {
        super();
        this.scr = scr;
        var hero: en.Hero = pr.Game.ME.hero;
        this.disableShowHUD = true;
        super.closeAllSays();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(scr, null), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (scr.cx + scr.xr) * 24.0 + scr.dir * 24 * 2.6, -scr.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_14838, 0, "");
        this.cm.__add(__anon_14839, 100, null);
        this.cm.__add(() -> hero.lookAt(scr), 0, null);
        this.cm.__add(__anon_14841, 200, null);
        this.cm.__add(() -> scr.say(Lang.t.get("Je sais ce que vous avez fait.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14843, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(__anon_14845, 150, null);
        this.cm.__add(() -> hero.spr.get_anim().play("me", null, null), 0, null);
        this.cm.__add(__anon_14847, 1000, null);
        this.cm.__add(() -> scr.say(Lang.t.get("Oui. Je connais TOUS vos petits secrets.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14849, 0, "");
        this.cm.__add(() -> scr.say(Lang.t.get("Et je les consigne dans mon grimoire.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14851, 0, "");
        this.cm.__add(() -> scr.say(Lang.t.get("C'est mon travail.", null), 12589080, null, null), 0, null);
        this.cm.__add(__anon_14853, 0, "");
        this.cm.__add(() -> scr.say(Lang.t.get("Vous tuez des trucs, je note.", null), null, null, null), 0, null);
        this.cm.__add(__anon_14855, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> hero.spr.get_anim().play("yes", null, null), 0, null);
        this.cm.__add(__anon_14858, 1200, null);
        this.cm.__add(() -> this.onComplete(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onSkip = this.onComplete;
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        pr.Game.ME.user.story.incNpcProgress(this.scr.npcId);
        pr.Game.ME.hero.spr.get_anim().stopWithStateAnims();
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        new StatsPanel();
    }

    public static function __anon_14838(): Void {
    }

    public static function __anon_14839(): Void {
    }

    public static function __anon_14841(): Void {
    }

    public static function __anon_14843(): Void {
    }

    public static function __anon_14845(): Void {
    }

    public static function __anon_14847(): Void {
    }

    public static function __anon_14849(): Void {
    }

    public static function __anon_14851(): Void {
    }

    public static function __anon_14853(): Void {
    }

    public static function __anon_14855(): Void {
    }

    public static function __anon_14858(): Void {
    }
}
