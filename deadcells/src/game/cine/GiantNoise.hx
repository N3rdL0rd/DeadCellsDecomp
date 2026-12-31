// This file has been completely decompiled.
package cine;

import level.LevelAudio;

class GiantNoise extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        this.cm.create({
            pr.Game.ME.curLevel.lAudio.playEventAt(hxd.Res.sfx.cine.big_door_break, this.hero.getFootX() + 48.0, this.hero.getCenterY(), null, null, null);
            500;
            this.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame();
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            this.hero.dir = 1;
            pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5);
        });
        this.cm.__add(function(): Void {
        var value: Null<Float> = 0.15;
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(15031087, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
