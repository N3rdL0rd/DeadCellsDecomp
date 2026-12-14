// This file has been completely decompiled.
package cine;

import ui.ForgeUnderground;

class MeetSmallBS extends GameCinematic {
    public var sbs: en.inter.npc.SmallBlacksmith;

    public function new(sbs: en.inter.npc.SmallBlacksmith) {
        super();
        this.sbs = sbs;
        this.sbs = sbs;
        var hero: en.Hero = pr.Game.ME.hero;
        this.disableShowHUD = true;
        super.closeAllSays();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(sbs, null), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (sbs.cx + sbs.xr) * 24.0 - sbs.dir * 24 * 2.4, -sbs.dir, 2.0, null), 0, null);
        this.cm.__add(__anon_14895, 0, "");
        this.cm.__add(() -> hero.lookAt(sbs), 0, null);
        this.cm.__add(__anon_14897, 100, null);
        this.cm.__add(() -> hero.lookAt(sbs), 0, null);
        this.cm.__add(__anon_14899, 300, null);
        this.cm.__add(() -> sbs.say(Lang.t.get("Hé toi là !", null), null, null, null), 0, null);
        this.cm.__add(__anon_14901, 0, "");
        this.cm.__add(() -> sbs.say(Lang.t.get("J'bosse pour le Forgeron !", null), null, null, null), 0, null);
        this.cm.__add(__anon_14903, 0, "");
        this.cm.__add(() -> sbs.say(Lang.t.get("J'peux t'retaper ton matos pour pas cher...", null), null, null, null), 0, null);
        this.cm.__add(__anon_14905, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(__anon_14907, 200, null);
        this.cm.__add(() -> sbs.say(Lang.t.get("Je suis pas censé me trouver là, hein...", null), 8717059, null, null), 0, null);
        this.cm.__add(__anon_14909, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(__anon_14911, 400, null);
        this.cm.__add(() -> sbs.say(Lang.t.get("Ca reste entre nous ok ?", null), 8717059, null, null), 0, null);
        this.cm.__add(__anon_14913, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(__anon_14915, 300, null);
        this.cm.__add(() -> hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_14917, 500, null);
        this.cm.__add(() -> hero.spr.get_anim().play("yes", null, null), 0, null);
        this.cm.__add(__anon_14919, 900, null);
        this.cm.__add(() -> sbs.say(Lang.t.get("Bon alors vas y, t'as combien sur toi ?", null), null, null, null), 0, null);
        this.cm.__add(__anon_14921, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(__anon_14923, 200, null);
        this.cm.__add(() -> this.onComplete(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onSkip = this.onComplete;
    }

    public function onComplete(): Void {
        this.bars = 0.0;
        pr.Game.ME.hero.spr.get_anim().stopWithStateAnims();
        pr.Game.ME.user.story.incNpcProgress(this.sbs.npcId);
        super.closeAllSays();
        pr.Game.ME.curLevel.viewport.track(pr.Game.ME.hero, null);
        new ForgeUnderground();
    }

    public static function __anon_14895(): Void {
    }

    public static function __anon_14897(): Void {
    }

    public static function __anon_14899(): Void {
    }

    public static function __anon_14901(): Void {
    }

    public static function __anon_14903(): Void {
    }

    public static function __anon_14905(): Void {
    }

    public static function __anon_14907(): Void {
    }

    public static function __anon_14909(): Void {
    }

    public static function __anon_14911(): Void {
    }

    public static function __anon_14913(): Void {
    }

    public static function __anon_14915(): Void {
    }

    public static function __anon_14917(): Void {
    }

    public static function __anon_14919(): Void {
    }

    public static function __anon_14921(): Void {
    }

    public static function __anon_14923(): Void {
    }
}
