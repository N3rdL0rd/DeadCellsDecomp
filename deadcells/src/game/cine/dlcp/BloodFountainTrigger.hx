// This file has been completely decompiled.
package cine.dlcp;

class BloodFountainTrigger extends GameCinematic {
    public function new(fountain: en.inter.BloodFountain) {
        super();
        var hero: en.Hero = pr.Game.ME.hero;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 - fountain.radius, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_17547, 0, "walk");
        this.cm.__add(() -> hero.lookAt(fountain), 0, null);
        this.cm.__add(__anon_17549, 500, null);
        this.cm.__add(() -> hero.spr.get_anim().play("remain", null, null).loop(null), 0, null);
        this.cm.__add(__anon_17551, 500, null);
        this.cm.__add(() -> hero.say(Lang.t.get("DLCP_LORE_PG_FOUNTAIN_1", null), null, null, null), 0, null);
        this.cm.__add(__anon_17553, 0, "");
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(__anon_17555, 500, null);
        this.cm.__add(() -> hero.spr.get_anim().stopWithoutStateAnims(null, null), 0, null);
        this.cm.__add(() -> this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 + fountain.radius, 1, 2.0, null), 0, null);
        this.cm.__add(__anon_17558, 0, "walk");
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(() -> fountain.beginFlow(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/blood_fountain_loop.wav", hxd.res.Sound) : hxd.res.Sound), (fountain.cx + fountain.xr) * 24.0, (fountain.cy + fountain.yr) * 24.0 - fountain.hei * 0.5, null), 0, null);
        this.cm.__add(() -> hero.bump(0.1, -0.1, null), 0, null);
        this.cm.__add(__anon_17563, 1000, null);
        this.cm.__add(() -> hero.lookAt(fountain), 0, null);
        this.cm.__add(__anon_17565, 500, null);
        this.cm.__add(() -> hero.spr.get_anim().play("remain", null, null).loop(null), 0, null);
        this.cm.__add(__anon_17567, 1000, null);
        this.cm.__add(() -> hero.say(Lang.t.get("...", null), null, null, null), 0, null);
        this.cm.__add(__anon_17569, 0, "");
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(() -> hero.say(Lang.t.get("DLCP_LORE_PG_FOUNTAIN_2", null), null, null, null), 0, null);
        this.cm.__add(__anon_17572, 0, "");
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(() -> hero.say(Lang.t.get("DLCP_LORE_PG_FOUNTAIN_3", null), null, null, null), 0, null);
        this.cm.__add(__anon_17575, 0, "");
        this.cm.__add(() -> hero.closeSay(), 0, null);
        this.cm.__add(__anon_17577, 500, null);
        this.cm.__add(() -> this.heroPlayAnim(hero, "what"), 0, null);
        this.cm.__add(__anon_17579, 0, "heroAnim");
        this.cm.__add(() -> {
        var var1: Int;
        if (fountain == null) {
            var1 = hero.dir;
        } else {
            var var13: Float = hero.cx + hero.xr;
            var1 = ((fountain.cx + fountain.xr) * 24.0 < var13 * 24.0 ? -1 : 1);
        }
        var var24: Int = (-var1 >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var24) {
            hero.onDirChange(var24);
        }
        hero.dir = var24;
        return;
    }, 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onSkip = () -> {
        fountain.beginFlow();
        hero.spr.get_anim().stopWithStateAnims();
        pr.Game.ME.curLevel.viewport.track(hero, null);
        this.destroyed = true;
        return;
    };
    }

    public static function __anon_17547(): Void {
    }

    public static function __anon_17549(): Void {
    }

    public static function __anon_17551(): Void {
    }

    public static function __anon_17553(): Void {
    }

    public static function __anon_17555(): Void {
    }

    public static function __anon_17558(): Void {
    }

    public static function __anon_17563(): Void {
    }

    public static function __anon_17565(): Void {
    }

    public static function __anon_17567(): Void {
    }

    public static function __anon_17569(): Void {
    }

    public static function __anon_17572(): Void {
    }

    public static function __anon_17575(): Void {
    }

    public static function __anon_17577(): Void {
    }

    public static function __anon_17579(): Void {
    }
}
