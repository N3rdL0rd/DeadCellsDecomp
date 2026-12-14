// This file has been completely decompiled.
package cine;

class FlyingSwordCine extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, doorPosX: Float, doorPosY: Float, door: en.FlyingSwordDoor, sword: en.SpeakingFlyingSword) {
        super();
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(() -> this.hero.cancelVelocities(), 0, null);
        this.cm.__add(() -> door.shake(1.0, 0.8), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/tumulus_hit_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("crouch", null, null).loop(null), 0, null);
        this.cm.__add(__anon_13265, 1000, null);
        this.cm.__add(() -> door.shake(1.0, 0.8), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/tumulus_hit_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(__anon_13269, 500, null);
        this.cm.__add(() -> door.shake(1.0, 0.8), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/tumulus_hit_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(__anon_13273, 500, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_13275, 2000, null);
        this.cm.__add(() -> {
        var var7: Null<Int>;
        var hero2: en.Hero = this.hero;
        var var14: cine.FlyingSwordCine = this;
        var hero3: en.Hero = this.hero;
        var var6: Float = doorPosX;
        if (doorPosX - (hero2.cx + hero2.xr) * 24.0 > 0.0) {
            var7 = 1;
        } else {
            var7 = -1;
        }
        var14.heroWalkUntil(hero3, var6, var7, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(__anon_13277, 0, "walk");
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("interact", null, null).loop(null), 0, null);
        this.cm.__add(__anon_13280, 800, null);
        this.cm.__add(() -> this.hero.spr.get_anim().stopWithStateAnims(), 0, null);
        this.cm.__add(() -> door.openDoor(null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 3.0), 0, null);
        this.cm.__add(__anon_13284, 3000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(4.0, 4.0, 0.5), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/tumulus_rolling_stone_end.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null), 0, null);
        this.cm.__add(() -> sword.playFirstAnim(), 0, null);
        this.cm.__add(__anon_13288, 800, null);
        this.cm.__add(() -> sword.setIdleState(), 0, null);
        this.cm.__add(() -> sword.say(Lang.t.get("Was it you... Was it you that freed me?", null), null, null, null), 0, null);
        this.cm.__add(__anon_13291, 0, "");
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_13293, 500, null);
        this.cm.__add(() -> sword.say(Lang.t.get("You smell like rotting flesh... and bloodlust and a lack of respect for life...", null), null, null, null), 0, null);
        this.cm.__add(__anon_13295, 0, "");
        this.cm.__add(() -> this.hero.spr.get_anim().play("fuckOff", null, null), 0, null);
        this.cm.__add(__anon_13297, 1500, null);
        this.cm.__add(() -> sword.say(Lang.t.get("But don’t think I’m just going to follow you around from now on! We could have a lot of fun together... if you remember to treat me well!!", null), null, null, null), 0, null);
        this.cm.__add(__anon_13299, 0, "");
        this.cm.__add(() -> sword.forceEquipItem(), 0, null);
        this.cm.__add(() -> sword.destroy(), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null), 0, null);
        this.cm.__add(__anon_13304, 1000, null);
        this.cm.__add(() -> this.closeAllSays(), 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
        pr.Game.ME.hero.pickBlueprint("FlyingSword");
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }

    public static function __anon_13265(): Void {
    }

    public static function __anon_13269(): Void {
    }

    public static function __anon_13273(): Void {
    }

    public static function __anon_13275(): Void {
    }

    public static function __anon_13277(): Void {
    }

    public static function __anon_13280(): Void {
    }

    public static function __anon_13284(): Void {
    }

    public static function __anon_13288(): Void {
    }

    public static function __anon_13291(): Void {
    }

    public static function __anon_13293(): Void {
    }

    public static function __anon_13295(): Void {
    }

    public static function __anon_13297(): Void {
    }

    public static function __anon_13299(): Void {
    }

    public static function __anon_13304(): Void {
    }
}
