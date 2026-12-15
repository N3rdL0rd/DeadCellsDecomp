// This file has been completely decompiled.
package cine.dlcp;

class BloodFountainTrigger extends GameCinematic {
    public function new(fountain: en.inter.BloodFountain) {
        super();
        var hero: en.Hero = pr.Game.ME.hero;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 - fountain.radius, 1, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        hero.lookAt(fountain);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("remain", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("DLCP_LORE_PG_FOUNTAIN_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithoutStateAnims(null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(hero, (fountain.cx + fountain.xr) * 24.0 + fountain.radius, 1, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        fountain.beginFlow();
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.addAmbientPoint((cast loaderTmp1.loadCache("sfx/env/blood_fountain_loop.wav", hxd.res.Sound) : hxd.res.Sound), (fountain.cx + fountain.xr) * 24.0, (fountain.cy + fountain.yr) * 24.0 - fountain.hei * 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.bump(0.1, -0.1, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.lookAt(fountain);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("remain", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("DLCP_LORE_PG_FOUNTAIN_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.say(Lang.t.get("DLCP_LORE_PG_FOUNTAIN_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.heroPlayAnim(hero, "what");
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "heroAnim");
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
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onSkip = () -> {
        fountain.beginFlow();
        hero.spr.get_anim().stopWithStateAnims();
        pr.Game.ME.curLevel.viewport.track(hero, null);
        this.destroyed = true;
        return;
    };
    }














}
