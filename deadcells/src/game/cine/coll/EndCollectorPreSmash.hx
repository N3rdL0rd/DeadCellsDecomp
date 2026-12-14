// This file has been completely decompiled.
package cine.coll;

import ui.LightTip;
import cine.coll.SmashCinem;

enum __ClosureCtx_7172 {
    Ctx(arg0: en.mob.Boss, arg1: EndCollectorPreSmash);
}

class EndCollectorPreSmash extends GameCinematic {
    public var hero: en.Hero;
    public var collector: en.mob.Boss;

    public function new(collector: en.mob.Boss, onEnd: (Void -> Void)) {
        super();
        this.hero = pr.Game.ME.hero;
        this.collector = collector;
        var lt: LightTip = collector.createLightTip(Direction.Up);
        var get3: String = Lang.t.get("En finir", null);
        lt.addControlLabel([14], get3, null);
        lt.hide();
        pr.Game.ME.data.stopGameTime = true;
        var reduceCollectorHei: (Void -> Float) = function(): Float {
        collector.hei = 36.0;
        return collector.hei;
    };
        var m: hxd.snd.Channel = Audio.ME.playMusic(tool.MusicManager.get("observatory_ambiance_full", null), null);
        m.set_volume(0.0);
        m.fadeTo(1.0, 10.0, null);
        this.cm.__beginNewQueue();
        this.cm.__add(() -> collector.lookAt(this.hero), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo((collector.cx + collector.xr) * 24.0, (collector.cy + collector.yr) * 24.0 - collector.hei * 0.5, null), 0, null);
        this.cm.__add((__anon_17028).bind(__ClosureCtx_7172.Ctx(collector, this)), 0, null);
        this.cm.__add(__anon_17030, 0, "anim");
        this.cm.__add(__anon_17031, 250, null);
        this.cm.__add(function() {
        var get2: String = Lang.t.get("Vous...", null);
        collector.say(get2, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_17033, 1500, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> {
        var hero2: en.Hero = this.hero;
        var var17: EndCollectorPreSmash = this;
        var hero3: en.Hero = this.hero;
        var var21: Float = (collector.cx + collector.xr) * 24.0;
        var var24: Float = hero2.cx + hero2.xr;
        var var11: Float = collector.cx;
        var11 += collector.xr;
        var11 *= 24.0;
        var17.walkUntil(hero3, var21 + 24 * (var11 < var24 * 24.0 ? 1 : -1) * 2, null, 0.15, true, 4.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_17036, 1500, null);
        this.cm.__add(reduceCollectorHei, 0, null);
        this.cm.__add(function() {
        var get2: String = Lang.t.get("Qu'avez vous fait, misérable...", null);
        collector.say(get2, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_17039, 0, "next");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(function() {
        var get2: String = Lang.t.get("Tout ce que je voulais, c'était sauver le Royaume...", null);
        collector.say(get2, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_17042, 0, "next");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(function() {
        var get2: String = Lang.t.get("...", null);
        collector.say(get2, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_17045, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("remain", null, null), 0, null);
        this.cm.__add(__anon_17048, 1000, null);
        this.cm.__add(function() {
        var get2: String = Lang.t.get("Le sauver...d'un couillon comme vous !!!", null);
        collector.say(get2, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_17050, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("fuckOff", null, null), 0, null);
        this.cm.__add(__anon_17053, 1000, null);
        this.cm.__add(function() {
        var get2: String = Lang.t.get("Nous sommes tellement foutus, ah ah ah...", null);
        collector.say(get2, null, null, null);
    }, 0, null);
        this.cm.__add(__anon_17055, 0, "");
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> lt.show(), 0, null);
        this.cm.__add(() -> lt.setDelayS(1.5), 0, null);
        this.cm.__add(__anon_17059, 1500, null);
        this.cm.__add(__anon_17060, 0, "");
        this.cm.__add(() -> lt.hide(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onDisposeCb = () -> {
        this.disableBars();
        new SmashCinem(this.hero.hasSkin("king", null), onEnd);
        return;
    };
    }

    public static function __anon_17028(collector: __ClosureCtx_7172): Void {
        (switch (collector) { case __ClosureCtx_7172.Ctx(__param, _): __param; }).spr.get_anim().play("lethalHit", null, null).onEnd(() -> (switch (collector) { case __ClosureCtx_7172.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_17030(): Void {
    }

    public static function __anon_17031(): Void {
    }

    public static function __anon_17033(): Void {
    }

    public static function __anon_17036(): Void {
    }

    public static function __anon_17039(): Void {
    }

    public static function __anon_17042(): Void {
    }

    public static function __anon_17045(): Void {
    }

    public static function __anon_17048(): Void {
    }

    public static function __anon_17050(): Void {
    }

    public static function __anon_17053(): Void {
    }

    public static function __anon_17055(): Void {
    }

    public static function __anon_17059(): Void {
    }

    public static function __anon_17060(): Void {
    }
}
