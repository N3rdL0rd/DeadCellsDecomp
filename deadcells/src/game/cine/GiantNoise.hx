// This file has been completely decompiled.
package cine;

import level.LevelAudio;

class GiantNoise extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/big_door_break.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        curLevelLAudio.playEventAt(loadCache2, (arg0Hero.cx + arg0Hero.xr) * 24.0 + 48.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        @:bypassAccessor arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var1: Null<Float> = 0.15;
        var var4: Null<Float> = cast 2;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var1 == null) {
            var1 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(15031087, cast(var1, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.monsterDoorSmokeExplosion((h.cx + h.xr) * 24.0 + pr.Game.ME.curLevel.viewport.wid * 0.5 + 60.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5 + 30.0, 96.0, 13219221, -1);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("rise", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("heardGiantNoise", 1);
    }




}
